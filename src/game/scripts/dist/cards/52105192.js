// GENERATED from 52105192.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52105192, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send the top card of your Deck to the GY;",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Hidden Armory" });
