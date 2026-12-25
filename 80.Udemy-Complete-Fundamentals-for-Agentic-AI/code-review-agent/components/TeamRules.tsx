"use client";

import { useMutation, useQuery } from "convex/react";
import { type FormEvent, useState } from "react";
import { api } from "@/convex/_generated/api";
import { errorText } from "./errorText";

export function TeamRules() {
  const rules = useQuery(api.rules.list);
  const addRule = useMutation(api.rules.add);
  const removeRule = useMutation(api.rules.remove);
  const [text, setText] = useState("");
  const [error, setError] = useState<string | null>(null);

  async function handleSubmit(event: FormEvent) {
    event.preventDefault();
    setError(null);
    try {
      await addRule({ text });
      setText("");
    } catch (e) {
      setError(errorText(e));
    }
  }

  return (
    <section className="panel space-y-3">
      <div>
        <h2 className="font-semibold">Team rules</h2>
        <p className="text-sm text-muted">
          The agent looks these up before every review.
        </p>
      </div>
      <ul className="space-y-1 text-sm">
        {rules?.map((rule) => (
          <li key={rule._id} className="flex items-start gap-3">
            <span className="min-w-0 flex-1 break-words">{rule.text}</span>
            <button
              onClick={() => removeRule({ id: rule._id })}
              aria-label={`Remove rule: ${rule.text}`}
              className="cursor-pointer text-muted hover:text-high"
            >
              Remove
            </button>
          </li>
        ))}
      </ul>
      <form onSubmit={handleSubmit} className="flex gap-2">
        <input
          aria-label="New rule"
          placeholder="Every function needs a docstring"
          value={text}
          onChange={(e) => setText(e.target.value)}
          className="field min-w-0 flex-1"
        />
        <button className="button" disabled={!text.trim()}>
          Add rule
        </button>
      </form>
      {error && (
        <p role="alert" className="text-sm text-high">
          {error}
        </p>
      )}
    </section>
  );
}
