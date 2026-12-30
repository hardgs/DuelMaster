// GENERATED from 31173519.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31173519, (c) => {
  c.ignition({
    range: ["monster"],
    description: "That monster cannot attack while it is face-up on the field.",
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
}, { name: "Rai Rider" });
