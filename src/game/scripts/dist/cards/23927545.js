// GENERATED from 23927545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(23927545, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each monster your opponent controls.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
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
}, { name: "Jurrac Protops" });
