// GENERATED from 31437713.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(31437713, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "your opponent cannot target this card for attacks.",
  });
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
    description: "this turn, this card can attack your opponent directly, but other monsters cannot attack.",
  });
}, { name: "Number 82: Heartlandraco" });
