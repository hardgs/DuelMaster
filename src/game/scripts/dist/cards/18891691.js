// GENERATED from 18891691.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(18891691, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each other Machine-Type monster on the field.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Machine",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Perfect Machine King" });
