// GENERATED from 61132951.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61132951, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster your opponent controls, before damage calculation: You can destroy that monster.",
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
}, { name: "Heroic Challenger - Night Watchman" });
