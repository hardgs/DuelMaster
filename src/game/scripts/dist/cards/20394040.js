// GENERATED from 20394040.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(20394040, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each \"Swamp Battleguard\" you control.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "field",
          filter: {
            names: ["swamp battleguard"],
          },
        }, g)));
      },
    },
  });
}, { name: "Lava Battleguard" });
