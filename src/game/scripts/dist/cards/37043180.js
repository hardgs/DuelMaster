// GENERATED from 37043180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37043180, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Banish that monster",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "D.D. Warrior" });
