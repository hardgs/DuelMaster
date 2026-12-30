// GENERATED from 87880531.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(87880531, (c) => {
  c.continuous({
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
          },
        },
      });
    },
    description: "this turn, it must attack all monsters your opponent controls once each, also other monsters you control cannot attack.",
  });
}, { name: "Diffusion Wave-Motion" });
