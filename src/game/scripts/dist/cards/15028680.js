// GENERATED from 15028680.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15028680, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish that monster",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "HTS Psyhemuth" });
