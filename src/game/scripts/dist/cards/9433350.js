// GENERATED from 9433350.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9433350, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If there is no face-up Field Spell Card on the field, destroy this card.",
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
}, { name: "Malefic Blue-Eyes White Dragon" });
