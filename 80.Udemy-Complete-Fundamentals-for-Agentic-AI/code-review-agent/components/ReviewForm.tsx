"use client";

import { useMutation } from "convex/react";
import { type ChangeEvent, type FormEvent, useRef, useState } from "react";
import { api } from "@/convex/_generated/api";
import type { Id } from "@/convex/_generated/dataModel";
import { errorText } from "./errorText";

// Which language to select when a file with this ending is opened.
const LANGUAGE_BY_ENDING: Record<string, string> = {
  py: "Python",
  ts: "TypeScript",
  tsx: "TypeScript",
  js: "JavaScript",
  jsx: "JavaScript",
  mjs: "JavaScript",
  sql: "SQL",
  go: "Go",
  java: "Java",
};
const LANGUAGES = [...new Set(Object.values(LANGUAGE_BY_ENDING)), "Other"];
const MAX_FILE_BYTES = 100_000;

// Contains bugs on purpose, so there is something to find.
const EXAMPLE = `import sqlite3

def get_user(name):
    conn = sqlite3.connect("app.db")
    query = "SELECT * FROM users WHERE name = '" + name + "'"
    return conn.execute(query).fetchone()

def average(numbers):
    total = 0
    for n in numbers:
        total += n
    return total / len(numbers)
`;

export function ReviewForm({
  onStarted,
}: {
  onStarted: (id: Id<"reviews">) => void;
}) {
  const startReview = useMutation(api.reviews.start);
  const fileInput = useRef<HTMLInputElement>(null);
  const [fileName, setFileName] = useState("example.py");
  const [code, setCode] = useState(EXAMPLE);
  const [language, setLanguage] = useState("Python");
  const [sending, setSending] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function handleFile(event: ChangeEvent<HTMLInputElement>) {
    const file = event.target.files?.[0];
    event.target.value = ""; // so the same file can be opened again
    if (!file) return;
    const text = file.size > MAX_FILE_BYTES ? null : await file.text();
    if (text === null || text.includes("\0")) {
      setError(`${file.name} is too big, or it is not a text file.`);
      return;
    }
    const ending = file.name.split(".").pop()?.toLowerCase() ?? "";
    setError(null);
    setFileName(file.name);
    setCode(text);
    setLanguage(LANGUAGE_BY_ENDING[ending] ?? "Other");
  }

  async function handleSubmit(event: FormEvent) {
    event.preventDefault();
    setSending(true);
    setError(null);
    try {
      onStarted(await startReview({ fileName, code, language }));
    } catch (e) {
      setError(errorText(e));
    } finally {
      setSending(false);
    }
  }

  return (
    <form onSubmit={handleSubmit} className="panel space-y-3">
      <div className="flex items-center gap-3">
        <label htmlFor="code" className="flex-1 font-semibold">
          Your code
        </label>
        <input
          ref={fileInput}
          type="file"
          aria-label="File to review"
          onChange={handleFile}
          className="hidden"
        />
        <button
          type="button"
          onClick={() => fileInput.current?.click()}
          className="field cursor-pointer font-medium"
        >
          Open file
        </button>
      </div>
      <textarea
        id="code"
        value={code}
        onChange={(e) => setCode(e.target.value)}
        spellCheck={false}
        rows={14}
        className="field block w-full resize-y font-mono"
      />
      <div className="flex flex-wrap items-center gap-3">
        <input
          aria-label="File name"
          value={fileName}
          onChange={(e) => setFileName(e.target.value)}
          className="field min-w-0 flex-1 font-mono"
        />
        <select
          aria-label="Language"
          value={language}
          onChange={(e) => setLanguage(e.target.value)}
          className="field"
        >
          {LANGUAGES.map((name) => (
            <option key={name}>{name}</option>
          ))}
        </select>
        <button className="button" disabled={sending || !code.trim()}>
          {sending ? "Starting…" : "Review file"}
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
