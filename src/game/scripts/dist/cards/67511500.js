// GENERATED from 67511500.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(67511500, (c) => {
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
            who: "me",
            kind: "monster",
            faceUp: true,
            race: "Dragon",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up Dragon-Type monsters you control for attacks.",
  });
}, { name: "Lady of D." });
