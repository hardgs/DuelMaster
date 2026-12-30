// GENERATED from 88928798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88928798, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the effect and destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Guard Mines" });
