// GENERATED from 95466842.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(95466842, (c) => {
  c.continuous({
    props: ["cannot_be_attack_target"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            faceUp: true,
            attribute: "WATER",
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up WATER monsters for attacks, except this one.",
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
            kind: "any",
            attribute: "WATER",
          },
        },
      });
    },
    description: "All WATER monsters you control gain 300 ATK.",
  });
}, { name: "Mermail Abysslung" });
