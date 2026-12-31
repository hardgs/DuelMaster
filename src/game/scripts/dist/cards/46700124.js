// GENERATED from 46700124.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(46700124, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each Machine-Type monster on the field.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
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
}, { name: "Machine King" });
