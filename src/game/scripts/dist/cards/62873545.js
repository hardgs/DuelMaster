// GENERATED from 62873545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(62873545, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each Dragon monster you control, except this card.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Dragon",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Dragon Master Knight" });
