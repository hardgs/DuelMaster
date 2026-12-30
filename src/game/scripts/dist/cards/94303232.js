// GENERATED from 94303232.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94303232, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "That monster cannot attack or change its battle position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Prevention Star" });
