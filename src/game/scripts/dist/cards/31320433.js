// GENERATED from 31320433.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(31320433, (c) => {
  c.continuous({
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
          },
        },
      });
    },
    description: "this turn, that monster can attack your opponent directly, also other monsters cannot attack.",
  });
}, { name: "Number 47: Nightmare Shark" });
