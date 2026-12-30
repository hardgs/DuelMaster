// GENERATED from 9666558.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(9666558, (c) => {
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
            race: "Dragon",
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up Dragon-Type monsters for attacks, except this one.",
  });
}, { name: "Golem Dragon" });
