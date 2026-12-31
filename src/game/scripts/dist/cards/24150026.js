// GENERATED from 24150026.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24150026, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Karakuri Muso mdl 818 \"Haipa\"" });
