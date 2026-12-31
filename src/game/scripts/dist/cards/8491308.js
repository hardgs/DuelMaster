// GENERATED from 8491308.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8491308, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack directly.",
    props: ["direct_attack"],
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    description: "After damage calculation, if this card battled: You can send 1 \"Sky Striker\" card from your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["sky striker"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Sky Striker Ace - Hayate" });
