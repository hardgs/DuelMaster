// GENERATED from 44920699.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(44920699, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "it gains 700 ATK until the end of this turn.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          race: "Beast-Warrior",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 700,
        def: 0,
        dur: "end_turn",
      });
    },
  });
  c.continuous({
    stat: {
      atk: 300,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "monster",
            race: "Beast-Warrior",
          },
        },
      });
    },
    description: "(This ATK gain remains even if this card leaves the field.) All Beast-Warrior-Type monsters you control gain 300 ATK.",
  });
}, { name: "Fire Formation - Tensen" });
