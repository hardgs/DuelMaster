// GENERATED from 43906884.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43906884, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When this Set card is destroyed by your opponent's card effect while you control a face-up \"Blackwing\" monster, inflict 1000 damage to your opponent and draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Blackwing - Boobytrap" });
