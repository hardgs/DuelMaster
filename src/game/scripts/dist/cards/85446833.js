// GENERATED from 85446833.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(85446833, (c) => {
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
            pos: "attack",
            atk: 0,
          },
        },
      });
    },
    description: "Your opponent cannot target face-up Attack Position monsters with 0 ATK for attacks.",
  });
}, { name: "Zerozerock" });
