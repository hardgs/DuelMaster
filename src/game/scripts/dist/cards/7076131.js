// GENERATED from 7076131.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7076131, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send 1 card from your Deck to the Graveyard with the same name as the selected card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Next to be Lost" });
