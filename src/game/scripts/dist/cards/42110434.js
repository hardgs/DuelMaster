// GENERATED from 42110434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42110434, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can send the top card of your Deck to the Graveyard and negate that attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Naturia Butterfly" });
