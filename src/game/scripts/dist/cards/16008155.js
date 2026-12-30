// GENERATED from 16008155.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16008155, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy this card if there are face-up monsters on the field other than this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Reptilianne Servant" });
