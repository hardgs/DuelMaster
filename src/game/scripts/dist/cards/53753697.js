// GENERATED from 53753697.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(53753697, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card in Defense Position, then if \"Max Metalmorph\" is not in your GY",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "selfLocation",
          where: "hand",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Zoa the Fiendish Beast" });
