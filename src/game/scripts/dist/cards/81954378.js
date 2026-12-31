// GENERATED from 81954378.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_target } from '../kit.js';

export default defineCard(81954378, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reaper Scythe - Dreadscythe",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          names: ["guardian dreadscythe"],
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to \"Guardian Dreadscythe\". It gains 500 ATK for each monster in the Graveyards.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "grave",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Reaper Scythe - Dreadscythe" });
