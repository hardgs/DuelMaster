// GENERATED from 77013169.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77013169, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can change its battle position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "toggle",
      });
    },
  });
}, { name: "Superheavy Samurai Swordsman" });
