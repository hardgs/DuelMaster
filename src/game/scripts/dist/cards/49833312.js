// GENERATED from 49833312.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49833312, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate that attack and Special Summon 1 \"Morphtronic\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Morphtronics, Scramble!" });
