// GENERATED from 65563871.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65563871, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can gain 600 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 600,
        who: "me",
      });
    },
  });
}, { name: "Sunvine Healer" });
