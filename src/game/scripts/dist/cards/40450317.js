// GENERATED from 40450317.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(40450317, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 2000 LP, then target 1 Level 4 or lower monster you control; for the rest of this turn after this card resolves, you cannot Special Summon monsters, also Special Summon 2 monsters from your Deck, with the same Type, Attribute, and Level as that monster, but with different names from each other a",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
          levelMax: 4,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Ties of the Brethren" });
