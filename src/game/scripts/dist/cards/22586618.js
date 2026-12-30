// GENERATED from 22586618.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(22586618, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from the GY (if it was there when the monster was Tribute Summoned) or hand (even if not).",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfOnField",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Tribute 1 WIND Winged Beast monster;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Beast",
          attribute: "WIND",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Simorgh of Darkness" });
