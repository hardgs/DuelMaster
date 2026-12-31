// GENERATED from 64990807.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64990807, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reveal 3 \"Ice Barrier\" monsters with different names in your hand to select 1 card your opponent controls. Destroy the opponent's card and Special Summon 1 \"Ice Barrier\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            names: ["ice barrier"],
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
}, { name: "Magic Triangle of the Ice Barrier" });
