// GENERATED from 97453744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(97453744, (c) => {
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
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent cannot target monsters for attacks, except this one.",
  });
}, { name: "Heroic Champion - Claivesolish" });
