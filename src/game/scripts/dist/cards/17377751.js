// GENERATED from 17377751.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(17377751, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "synchro_summoned",
    description: "When this card is Synchro Summoned: You can Special Summon 1 Level 4 or lower non-Tuner \"Blackwing\" monster from your hand, but its effects are negated.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["blackwing"],
            kind: "monster",
            levelMax: 4,
            nonTuner: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Blackwing - Gram the Shining Star" });
