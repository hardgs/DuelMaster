// GENERATED from 80457744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_op } from '../kit.js';

export default defineCard(80457744, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon this card from your hand in face-up Defense Position.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
          typeInc: "Tuner",
        },
        n: {
          min: 1,
          max: 1,
        },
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
            race: "Warrior",
          },
        },
      });
    },
    description: "All Warrior-Type monsters you control gain 300 ATK.",
  });
}, { name: "Boost Warrior" });
