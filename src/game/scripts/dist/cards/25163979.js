// GENERATED from 25163979.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25163979, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You take no battle damage from attacks involving your co-linked monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "World Legacy's Nightmare" });
