// GENERATED from 82255872.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(82255872, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can Special Summon 1 \"Ancient Warriors Token\" (Beast-Warrior/WIND/Level 1/ATK 500/DEF 500).",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "event",
          event: ["battle_destroyed"],
        }, {
          t: "event",
          event: "special_summoned",
          who: "opponent",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            attribute: "WIND",
            names: ["ancient warriors token"],
            level: 1,
            atk: 500,
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.quick({
    range: ["spell"],
    speed: 2,
    description: "You can banish this card from your GY;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "monster",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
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
    },
  });
}, { name: "Ancient Warriors Saga - Chivalrous Path" });
