// GENERATED from 89362180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89362180, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon that monster to your field in Defense Position, and if you do, it becomes Zombie-Type.",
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
}, { name: "Skelesaurus" });
