// GENERATED from 20546916.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(20546916, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each Plant-Type monster you control.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Plant",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Botanical Lion" });
