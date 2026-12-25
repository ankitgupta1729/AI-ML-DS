import { ConvexError } from "convex/values";

// Our own backend messages arrive as ConvexError. Anything else is unexpected.
export function errorText(error: unknown): string {
  return error instanceof ConvexError
    ? String(error.data)
    : "Something went wrong. Is `npm run dev` still running?";
}
