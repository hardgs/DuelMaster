// GENERATED from 73988674.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73988674, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If each player has an Extra Deck: Declare 1 Extra Deck monster card type (Fusion, Synchro, or Xyz); both players reveal their Extra Deck, and the player who has more cards of the declared card type gains 3000 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 3000,
        who: "me",
      });
    },
  });
}, { name: "Tri-and-Guess" });
