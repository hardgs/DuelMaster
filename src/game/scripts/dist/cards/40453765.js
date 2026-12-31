// GENERATED from 40453765.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(40453765, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each \"Lava Battleguard\" you control.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "field",
          filter: {
            names: ["lava battleguard"],
          },
        }, g)));
      },
    },
  });
}, { name: "Swamp Battleguard" });
