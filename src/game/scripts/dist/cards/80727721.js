// GENERATED from 80727721.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80727721, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon that monster from the Graveyard.",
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
}, { name: "Jurrac Aeolo" });
