// GENERATED from 25407643.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25407643, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "That monster cannot attack or activate its effects this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Secret Sanctuary of the Spellcasters" });
