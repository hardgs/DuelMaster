// GENERATED from 52675689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(52675689, (c) => {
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
            faceUp: true,
          },
        },
      });
    },
    description: "As long as this card remains face-up on the field, the selected monster cannot attack.",
  });
}, { name: "Invitation to a Dark Sleep" });
