// GENERATED from 30138615.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(30138615, (c) => {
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
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent's monsters cannot attack any monsters, except this one.",
  });
}, { name: "Nightmare-Eyes Restrict" });
