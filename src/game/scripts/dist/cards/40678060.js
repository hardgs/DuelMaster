// GENERATED from 40678060.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40678060, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "negate the effect of your opponent's first Spell Card or effect that resolves.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can gain 500 LP",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Angelica's Angelic Ring" });
