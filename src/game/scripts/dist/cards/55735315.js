// GENERATED from 55735315.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55735315, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack your opponent directly.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "cannot_attack",
        dur: "permanent",
      });
    },
  });
}, { name: "Soul Drain Dragon" });
