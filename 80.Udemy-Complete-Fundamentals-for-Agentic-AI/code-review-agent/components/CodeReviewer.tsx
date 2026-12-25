"use client";

import { useQuery } from "convex/react";
import { useState } from "react";
import { api } from "@/convex/_generated/api";
import type { Id } from "@/convex/_generated/dataModel";
import { ReviewForm } from "./ReviewForm";
import { ReviewResult } from "./ReviewResult";
import { TeamRules } from "./TeamRules";

export function CodeReviewer() {
  const reviews = useQuery(api.reviews.list);
  const [selectedId, setSelectedId] = useState<Id<"reviews"> | null>(null);

  return (
    <main className="mx-auto max-w-7xl p-4 sm:p-6">
      <header className="mb-5">
        <h1 className="text-2xl font-semibold">Code Review Agent</h1>
        <p className="text-sm text-muted">
          Open a file. The agent checks your rules, saves the problems it finds,
          and answers your questions.
        </p>
      </header>

      <div className="grid items-start gap-4 lg:grid-cols-2">
        <div className="min-w-0 space-y-4">
          <ReviewForm onStarted={setSelectedId} />
          <TeamRules />

          <section className="panel">
            <h2 className="mb-2 font-semibold">Past reviews</h2>
            {reviews?.length === 0 && (
              <p className="text-sm text-muted">No reviews yet.</p>
            )}
            <ul className="space-y-1">
              {reviews?.map((review) => (
                <li key={review._id}>
                  <button
                    onClick={() => setSelectedId(review._id)}
                    aria-current={review._id === selectedId}
                    className="flex w-full cursor-pointer items-center gap-3 rounded-md px-2 py-1.5 text-left text-sm hover:bg-background aria-[current=true]:bg-background"
                  >
                    <span className="min-w-0 flex-1 truncate font-mono">
                      {review.title}
                    </span>
                    <span className="text-muted">
                      {new Date(review._creationTime).toLocaleTimeString([], {
                        hour: "2-digit",
                        minute: "2-digit",
                      })}
                    </span>
                    <span className="text-muted">{review.language}</span>
                    <span className="text-muted">{review.status}</span>
                  </button>
                </li>
              ))}
            </ul>
          </section>
        </div>

        {selectedId ? (
          <ReviewResult key={selectedId} reviewId={selectedId} />
        ) : (
          <section className="panel text-sm text-muted">
            Your review will appear here. Press “Review file” to start with the
            example, or open a past review.
          </section>
        )}
      </div>
    </main>
  );
}
