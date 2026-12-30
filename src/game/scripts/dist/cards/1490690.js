// GENERATED from 1490690.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1490690, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can Special Summon 1 \"Horus\" monster from your hand or GY, but for the rest of this turn, you cannot Special Summon monsters with the same original name by the effect of \"Canopic Protector\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["horus"],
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
}, { name: "Canopic Protector" });
