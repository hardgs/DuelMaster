// GENERATED from 45674286.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45674286, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon it, also you cannot Special Summon for the rest of this turn, except Machine monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Machina Unclaspare" });
