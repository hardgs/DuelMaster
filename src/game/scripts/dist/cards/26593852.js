// GENERATED from 26593852.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26593852, (c) => {
  c.ignition({
    range: ["monster"],
    description: "At the start of the Damage Step, if this card battles a face-up non-DARK monster: Destroy that monster.",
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
}, { name: "Ally of Justice Catastor" });
