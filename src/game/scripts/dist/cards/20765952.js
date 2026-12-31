// GENERATED from 20765952.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20765952, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 1 face-up Spell Card on the field. The controller of the Spell Card takes 500 points of damage during each of your Standby Phases. When the selected card is removed from the field, destroy this card.",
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
}, { name: "Mask of Dispel" });
