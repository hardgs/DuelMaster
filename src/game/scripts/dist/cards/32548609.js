// GENERATED from 32548609.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32548609, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can destroy that monster immediately with this card's effect without flipping it face-up or applying damage calculation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Wattmole" });
