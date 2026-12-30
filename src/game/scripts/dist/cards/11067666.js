// GENERATED from 11067666.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11067666, (c) => {
  c.ignition({
    range: ["spell"],
    description: "negate that effect, then destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "White Wing Magician" });
