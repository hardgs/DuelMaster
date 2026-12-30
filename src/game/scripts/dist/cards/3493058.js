// GENERATED from 3493058.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3493058, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy 1 Spell/Trap on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "both",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Dicephoon" });
