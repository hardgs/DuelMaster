// GENERATED from 97234686.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97234686, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent discards 1 card of their choice.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "Gladiator Lash" });
