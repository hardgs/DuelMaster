// GENERATED from 14568951.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(14568951, (c) => {
  c.continuous({
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
        },
      });
    },
    description: "this turn, that monster's effects are negated, also that monster cannot attack.",
  });
}, { name: "Blue Dragon Ninja" });
