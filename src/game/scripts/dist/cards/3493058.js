// GENERATED from 3493058.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3493058, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Roll a six-sided die and apply the result.\n● 2, 3, or 4: Destroy 1 Spell/Trap on the field.\n● 5: Destroy 2 Spells/Traps on the field.\n● 1 or 6: You take 1000 damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Dicephoon" });
