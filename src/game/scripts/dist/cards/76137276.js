// GENERATED from 76137276.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76137276, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 card and chain this card to a Spell Card you activated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Spell Reclamation" });
