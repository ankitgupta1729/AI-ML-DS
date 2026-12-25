import agent from "@convex-dev/agent/convex.config";
import { defineApp } from "convex/server";
import { v } from "convex/values";

// Naming the variable here makes Convex refuse to start without it, so a
// missing key shows up straight away and not in the middle of a review.
const app = defineApp({ env: { OPENAI_API_KEY: v.string() } });

// Adds the Agent component, which brings its own tables for threads and messages.
app.use(agent);

export default app;
