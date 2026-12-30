// GENERATED from 53136004.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53136004, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack during the turn you activate this effect.",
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
}, { name: "Emperor of Prophecy" });
