// GENERATED from 89462956.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89462956, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each player shuffles their Deck, then each player draws 1 card, then each player discards 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "both",
      });
    },
  });
}, { name: "Dealer's Choice" });
