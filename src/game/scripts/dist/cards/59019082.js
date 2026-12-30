// GENERATED from 59019082.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59019082, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Send the top 2 cards of your Deck to the GY",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Garoth, Lightsworn Warrior" });
