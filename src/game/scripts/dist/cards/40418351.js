// GENERATED from 40418351.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(40418351, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each Monster Card in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Cyberdark Dragon" });
