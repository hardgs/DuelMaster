// GENERATED from 10979723.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(10979723, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 400 ATK for each \"Amazoness\" monster you control.",
    stat: {
      atk: (g, t) => {
        return (400 * len(kit_candidates({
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
}, { name: "Amazoness Tiger" });
