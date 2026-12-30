// GENERATED from 68456353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68456353, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of an opponent's Spell/Trap Card and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Exterio's Fang" });
