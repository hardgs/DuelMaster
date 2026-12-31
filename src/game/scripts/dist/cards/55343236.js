// GENERATED from 55343236.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55343236, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If there is no face-up Field Spell on the field, destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Malefic Red-Eyes Black Dragon" });
