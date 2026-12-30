// GENERATED from 2122975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2122975, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 card and chain this card to a Trap Card you activated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Trap Reclamation" });
