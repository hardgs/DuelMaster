// GENERATED from 17223202.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17223202, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon it to your field, ignoring its Summoning conditions, but neither player can activate its effects this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Amazoness Chain Master - Brink of Death Chain Dance" });
