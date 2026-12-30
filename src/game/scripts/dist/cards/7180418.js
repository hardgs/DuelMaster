// GENERATED from 7180418.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7180418, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card cannot attack in the same turn it is Normal Summoned, Flip Summoned, or Special Summoned.",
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
}, { name: "Armor Exe" });
