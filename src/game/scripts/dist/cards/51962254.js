// GENERATED from 51962254.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(51962254, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each face-up WIND monster you control.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            attribute: "WIND",
            kind: "monster",
            faceUp: true,
          },
        }, g)));
      },
    },
  });
}, { name: "Hunter Owl" });
