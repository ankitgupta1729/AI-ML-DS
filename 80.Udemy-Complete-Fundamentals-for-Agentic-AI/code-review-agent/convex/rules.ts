import { ConvexError, v } from "convex/values";
import { internalQuery, mutation, query } from "./_generated/server";

const MAX_RULES = 50;

export const list = query({
  args: {},
  handler: async (ctx) => await ctx.db.query("rules").take(MAX_RULES),
});

export const add = mutation({
  args: { text: v.string() },
  handler: async (ctx, args) => {
    const text = args.text.trim();
    if (!text || text.length > 300) {
      throw new ConvexError("A rule must be 1 to 300 characters long.");
    }
    const existing = await ctx.db.query("rules").take(MAX_RULES);
    if (existing.length === MAX_RULES) {
      throw new ConvexError(`You can have at most ${MAX_RULES} rules.`);
    }
    await ctx.db.insert("rules", { text });
  },
});

export const remove = mutation({
  args: { id: v.id("rules") },
  handler: async (ctx, { id }) => {
    await ctx.db.delete("rules", id);
  },
});

// "internal" functions can't be called from the browser. The agent's
// getTeamRules tool uses this one.
export const listText = internalQuery({
  args: {},
  handler: async (ctx): Promise<string[]> => {
    const rules = await ctx.db.query("rules").take(MAX_RULES);
    return rules.map((rule) => rule.text);
  },
});
