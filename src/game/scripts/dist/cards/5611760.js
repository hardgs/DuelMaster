// GENERATED from 5611760.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(5611760, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If there are 2 or more different Monster Types among the Level 10 or higher monsters on the field: Shuffle all cards except this one from both players' hands, fields, and GYs into the Deck, then each player draws 5 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 5,
        who: "both",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your GY; add 1 \"Crystal Beast\" monster and 1 Field Spell from your Deck to your hand. You can only apply each effect of \"Rainbow Bridge of Salvation\" once per Duel.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["crystal beast"],
            race: "Beast",
            kind: "spell",
            isFieldSpell: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Rainbow Bridge of Salvation" });
