// GENERATED from 45298492.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(45298492, (c) => {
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
            race: "Warrior",
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up Warrior-Type monsters for attacks, except this one.",
  });
}, { name: "Scarred Warrior" });
