// GENERATED from 12527118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(12527118, (c) => {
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
    description: "your opponent's monsters cannot attack directly for the rest of this turn.",
  });
}, { name: "Cassimolar" });
