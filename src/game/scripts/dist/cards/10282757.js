// GENERATED from 10282757.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(10282757, (c) => {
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
            level: 4,
            isXyz: true,
          },
        },
      });
    },
    description: "Rank 4 or higher Xyz Monsters cannot attack.",
  });
}, { name: "Planckton" });
