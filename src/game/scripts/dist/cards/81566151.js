// GENERATED from 81566151.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(81566151, (c) => {
  c.continuous({
    range: ["monster"],
    description: "(You do not use \"Polymerization\".) This card gains 400 ATK for each Spell/Trap Card on the field.",
    stat: {
      atk: (g, t) => {
        return (400 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
          },
        }, g)));
      },
    },
  });
}, { name: "Elemental HERO Flare Neos" });
