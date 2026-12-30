// GENERATED from 54161401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(54161401, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "you can send the top card of your Deck to the Graveyard to Special Summon this card from your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "trap",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Naturia Rock" });
