import {
  createThread,
  listUIMessages,
  syncStreams,
  vStreamArgs,
} from "@convex-dev/agent";
import { paginationOptsValidator } from "convex/server";
import { ConvexError, v } from "convex/values";
import { components, internal } from "./_generated/api";
import {
  internalAction,
  internalMutation,
  mutation,
  query,
} from "./_generated/server";
import { codeReviewAgent } from "./agent";
import { severity } from "./schema";

const MAX_CODE_LENGTH = 20_000;
const MAX_QUESTION_LENGTH = 2_000;

// ---------- Mutations: the browser calls these to change something ----------

export const start = mutation({
  args: { fileName: v.string(), code: v.string(), language: v.string() },
  handler: async (ctx, { fileName, code, language }) => {
    if (!code.trim()) throw new ConvexError("Open a file or paste some code first.");
    if (code.length > MAX_CODE_LENGTH) {
      throw new ConvexError(
        `The code is too long. The limit is ${MAX_CODE_LENGTH} characters.`,
      );
    }

    // 1. Create a thread: the conversation the agent will remember.
    const title = fileName.trim().slice(0, 100) || "Untitled";
    const threadId = await createThread(ctx, components.agent, { title });

    // 2. Save the request as the first message in the thread.
    const numberedCode = code
      .split(/\r?\n/)
      .map((line, i) => `${i + 1} | ${line}`)
      .join("\n");
    const { messageId } = await codeReviewAgent.saveMessage(ctx, {
      threadId,
      prompt: `Please review this ${language} file, ${title}:\n\n${numberedCode}`,
      skipEmbeddings: true, // mutations can't call OpenAI; the action does it
    });

    // 3. Save the review, so the page can list it.
    const reviewId = await ctx.db.insert("reviews", {
      title,
      language,
      code,
      threadId,
      status: "working",
    });

    // 4. Run the agent in the background. The page doesn't have to wait.
    await ctx.scheduler.runAfter(0, internal.reviews.runAgent, {
      reviewId,
      threadId,
      promptMessageId: messageId,
    });
    return reviewId;
  },
});

export const ask = mutation({
  args: { reviewId: v.id("reviews"), question: v.string() },
  handler: async (ctx, { reviewId, question }) => {
    const review = await ctx.db.get("reviews", reviewId);
    if (!review) throw new ConvexError("This review does not exist.");
    if (review.status === "working") {
      throw new ConvexError("Wait for the agent to finish first.");
    }
    if (!question.trim() || question.length > MAX_QUESTION_LENGTH) {
      throw new ConvexError(
        `A question must be 1 to ${MAX_QUESTION_LENGTH} characters long.`,
      );
    }

    // Same thread as before, so the agent still knows the code.
    const { messageId } = await codeReviewAgent.saveMessage(ctx, {
      threadId: review.threadId,
      prompt: question.trim(),
      skipEmbeddings: true,
    });
    await ctx.db.patch("reviews", reviewId, { status: "working" });
    await ctx.scheduler.runAfter(0, internal.reviews.runAgent, {
      reviewId,
      threadId: review.threadId,
      promptMessageId: messageId,
    });
  },
});

// ---------- Action: the only kind of function that may call OpenAI ----------

export const runAgent = internalAction({
  args: {
    reviewId: v.id("reviews"),
    threadId: v.string(),
    promptMessageId: v.string(),
  },
  handler: async (ctx, { reviewId, threadId, promptMessageId }) => {
    try {
      const result = await codeReviewAgent.streamText(
        ctx,
        { threadId },
        { promptMessageId },
        // Saves the answer piece by piece, so the page shows it being typed.
        { saveStreamDeltas: true },
      );
      await result.text; // wait for the end; throws if OpenAI failed
      await ctx.runMutation(internal.reviews.setStatus, {
        reviewId,
        status: "done",
      });
    } catch (error) {
      // The full reason goes to the terminal, not to the browser.
      console.error("The agent failed:", error);
      await ctx.runMutation(internal.reviews.setStatus, {
        reviewId,
        status: "failed",
      });
    }
  },
});

// ---------- Internal mutations: only our own backend can call these ----------

export const setStatus = internalMutation({
  args: {
    reviewId: v.id("reviews"),
    status: v.union(v.literal("done"), v.literal("failed")),
  },
  handler: async (ctx, { reviewId, status }) => {
    await ctx.db.patch("reviews", reviewId, { status });
  },
});

export const saveIssue = internalMutation({
  args: {
    threadId: v.string(),
    severity,
    line: v.number(),
    title: v.string(),
    suggestion: v.string(),
  },
  handler: async (ctx, { threadId, ...issue }) => {
    const review = await ctx.db
      .query("reviews")
      .withIndex("by_thread", (q) => q.eq("threadId", threadId))
      .unique();
    if (!review) throw new Error(`No review for thread ${threadId}`);
    await ctx.db.insert("issues", { reviewId: review._id, ...issue });
  },
});

// ---------- Queries: the page updates by itself when these results change ----

export const list = query({
  args: {},
  handler: async (ctx) => {
    const reviews = await ctx.db.query("reviews").order("desc").take(20);
    return reviews.map(({ _id, _creationTime, title, language, status }) => ({
      _id,
      _creationTime,
      title,
      language,
      status,
    }));
  },
});

export const get = query({
  args: { reviewId: v.id("reviews") },
  handler: async (ctx, { reviewId }) => {
    const review = await ctx.db.get("reviews", reviewId);
    if (!review) return null;
    const issues = await ctx.db
      .query("issues")
      .withIndex("by_review", (q) => q.eq("reviewId", reviewId))
      .take(100);
    return { ...review, issues };
  },
});

export const messages = query({
  args: {
    threadId: v.string(),
    paginationOpts: paginationOptsValidator,
    streamArgs: vStreamArgs,
  },
  handler: async (ctx, args) => {
    const paginated = await listUIMessages(ctx, components.agent, args);
    const streams = await syncStreams(ctx, components.agent, args);
    return { ...paginated, streams };
  },
});
