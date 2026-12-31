// GENERATED from 82377606.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82377606, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card to select 1 face-up \"Ally of Justice\" monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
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
}, { name: "Ally of Justice Unlimiter" });
