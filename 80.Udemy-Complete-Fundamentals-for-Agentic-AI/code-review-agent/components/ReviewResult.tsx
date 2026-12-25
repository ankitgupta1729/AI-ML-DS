"use client";

import { useUIMessages } from "@convex-dev/agent/react";
import { useMutation, useQuery } from "convex/react";
import { type FormEvent, useState } from "react";
import Markdown from "react-markdown";
import { api } from "@/convex/_generated/api";
import type { Id } from "@/convex/_generated/dataModel";
import { errorText } from "./errorText";

const SEVERITY_ORDER = { high: 0, medium: 1, low: 2 };
const SEVERITY_COLOR = {
  high: "text-high",
  medium: "text-medium",
  low: "text-low",
};

export function ReviewResult({ reviewId }: { reviewId: Id<"reviews"> }) {
  // Both hooks are live: when the database changes, this component redraws.
  const review = useQuery(api.reviews.get, { reviewId });
  const messages = useUIMessages(
    api.reviews.messages,
    review ? { threadId: review.threadId } : "skip",
    { initialNumItems: 50, stream: true },
  );

  if (!review) {
    return (
      <section className="panel text-sm text-muted">
        {review === null ? "This review does not exist." : "Loading…"}
      </section>
    );
  }

  const working = review.status === "working";
  const issues = [...review.issues].sort(
    (a, b) =>
      SEVERITY_ORDER[a.severity] - SEVERITY_ORDER[b.severity] ||
      a.line - b.line,
  );
  // The first message is the code itself, which is already on the page.
  // Messages without text are tool calls: their results show up as issues.
  const chat = messages.results.slice(1).filter((message) => message.text);

  return (
    <section className="panel min-w-0 space-y-5">
      <div>
        <h2 className="truncate font-mono font-semibold">{review.title}</h2>
        <p role="status" className="text-sm text-muted">
          {working && "The agent is working…"}
          {review.status === "done" && `Done. ${issues.length} issue(s) saved.`}
          {review.status === "failed" &&
            "The agent failed. The reason is in the terminal running npm run dev."}
        </p>
      </div>

      {issues.length > 0 && (
        <ol className="divide-y divide-line border-y border-line">
          {issues.map((issue) => (
            <li key={issue._id} className="py-3 text-sm">
              <p className="font-medium">
                <span className={SEVERITY_COLOR[issue.severity]}>
                  {issue.severity}
                </span>
                <span className="text-muted"> · line {issue.line} · </span>
                {issue.title}
              </p>
              <p className="mt-1 text-muted">{issue.suggestion}</p>
            </li>
          ))}
        </ol>
      )}

      {chat.map((message) =>
        message.role === "user" ? (
          <p
            key={message.key}
            className="whitespace-pre-wrap rounded-md bg-background p-3 text-sm font-medium"
          >
            {message.text}
          </p>
        ) : (
          <div key={message.key} className="markdown">
            <Markdown>{message.text}</Markdown>
          </div>
        ),
      )}

      <FollowUp reviewId={reviewId} disabled={working} />
    </section>
  );
}

function FollowUp({
  reviewId,
  disabled,
}: {
  reviewId: Id<"reviews">;
  disabled: boolean;
}) {
  const ask = useMutation(api.reviews.ask);
  const [question, setQuestion] = useState("");
  const [error, setError] = useState<string | null>(null);

  async function handleSubmit(event: FormEvent) {
    event.preventDefault();
    setError(null);
    try {
      await ask({ reviewId, question });
      setQuestion("");
    } catch (e) {
      setError(errorText(e));
    }
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-2">
      <div className="flex gap-2">
        <input
          aria-label="Follow-up question"
          placeholder="Ask about this review"
          value={question}
          onChange={(e) => setQuestion(e.target.value)}
          className="field min-w-0 flex-1"
        />
        <button className="button" disabled={disabled || !question.trim()}>
          Ask
        </button>
      </div>
      {error && (
        <p role="alert" className="text-sm text-high">
          {error}
        </p>
      )}
    </form>
  );
}
