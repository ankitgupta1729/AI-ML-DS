import { defineSchema, defineTable } from "convex/server";
import { v } from "convex/values";

export const severity = v.union(
  v.literal("high"),
  v.literal("medium"),
  v.literal("low"),
);

// The chat messages are not here: the Agent component stores those itself.
export default defineSchema({
  // One row each time someone presses "Review file".
  reviews: defineTable({
    title: v.string(), // the file name
    language: v.string(),
    code: v.string(),
    threadId: v.string(), // links to the conversation in the Agent component
    status: v.union(
      v.literal("working"),
      v.literal("done"),
      v.literal("failed"),
    ),
  }).index("by_thread", ["threadId"]),

  // Problems the agent found. The agent adds these with its saveIssue tool.
  issues: defineTable({
    reviewId: v.id("reviews"),
    severity,
    line: v.number(),
    title: v.string(),
    suggestion: v.string(),
  }).index("by_review", ["reviewId"]),

  // Your own coding rules. The agent reads these with its getTeamRules tool.
  rules: defineTable({ text: v.string() }),
});
