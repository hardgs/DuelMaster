// GENERATED from 23309606.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(23309606, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each monster your opponent controls.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Infernal Incinerator" });
