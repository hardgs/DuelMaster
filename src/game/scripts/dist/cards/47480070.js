// GENERATED from 47480070.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(47480070, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each \"Amazoness\" monster you control.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["amazoness"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Amazoness Paladin" });
