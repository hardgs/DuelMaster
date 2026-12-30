// GENERATED from 39373426.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39373426, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy this card during your 3rd End Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "SPYRAL MISSION - Recapture" });
