// GENERATED from 56931015.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56931015, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack the turn you activate this effect.",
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
}, { name: "Gravity Behemoth" });
