// GENERATED from 42029847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42029847, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card can be treated as 2 Tributes for the Tribute Summon of a Fairy-Type monster. After this card is Special Summoned to your side of the field, you can Normal Summon 1 \"Melodious\" monster during your Main Phase this turn, in addition to your Normal Summon/Set. (You can only gain this effect on",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Fairy",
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
}, { name: "Serenade the Melodious Diva" });
