// GENERATED from 7391448.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7391448, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon that monster to your field in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Goyo Guardian" });
