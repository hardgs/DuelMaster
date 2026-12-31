// GENERATED from 50532786.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(50532786, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each face-up WATER monster you control, except this card.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            attribute: "WATER",
            kind: "monster",
            faceUp: true,
          },
        }, g)));
      },
    },
  });
}, { name: "Jawsman" });
