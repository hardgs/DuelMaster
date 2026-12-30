// GENERATED from 65758454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65758454, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Ganbara Lancer\" from your hand or Graveyard in face-up Defense Position.",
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
            faceUp: true,
            pos: "defense",
            names: ["ganbara lancer"],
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
}, { name: "Ganbara Lancer" });
