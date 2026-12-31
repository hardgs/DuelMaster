// GENERATED from 84055227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(84055227, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each Spell Counter on it.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spell",
          },
        }, g)));
      },
    },
  });
}, { name: "Maiden of Macabre" });
