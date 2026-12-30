// GENERATED from 34568403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34568403, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon that monster to your side of the field.",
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
}, { name: "Arcana Force VII - The Chariot" });
