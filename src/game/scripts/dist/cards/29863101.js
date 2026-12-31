// GENERATED from 29863101.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29863101, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Return 1 \"/Assault Mode\" monster from your hand to the Deck. Draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["/assault mode"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Assault Teleport" });
