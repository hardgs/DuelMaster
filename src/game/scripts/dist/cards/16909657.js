// GENERATED from 16909657.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16909657, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon that monster from the Graveyard to your side of the field in face-up Defense Position.",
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
}, { name: "Reptilianne Scylla" });
