// GENERATED from 44792253.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44792253, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card on the field is removed from play, you can select 1 face-up card your opponent controls and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "D.D. Destroyer" });
