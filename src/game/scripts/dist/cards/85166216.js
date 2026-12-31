// GENERATED from 85166216.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85166216, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When this card is sent from your hand to your Graveyard by an opponent's card effect: You gain 2000 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 2000,
        who: "me",
      });
    },
  });
}, { name: "Elephant Statue of Blessing" });
