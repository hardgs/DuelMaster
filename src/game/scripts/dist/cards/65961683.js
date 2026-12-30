// GENERATED from 65961683.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65961683, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can destroy the monster immediately with this card's effect without flipping it face-up or applying damage calculation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Jurrac Velphito" });
