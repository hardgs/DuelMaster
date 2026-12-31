// GENERATED from 43644025.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43644025, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Tribute 1 face-up \"Chrysalis\" monster you control to Special Summon 1 \"Neo-Spacian\" monster written in the card text of that card from either player's Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
          filter: {
            names: ["chrysalis", "neo-spacian"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Cocoon Rebirth" });
