// GENERATED from 16475472.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16475472, (c) => {
  c.ignition({
    range: ["monster"],
    description: "(This card is always treated as an \"Archfiend\" card.)\nBanish any monster destroyed by battle with this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Lesser Fiend" });
