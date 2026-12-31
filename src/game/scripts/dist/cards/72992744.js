// GENERATED from 72992744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(72992744, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card is the only monster on the field, it gains 1000 ATK for each card in the Spell & Trap Card Zones.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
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
}, { name: "Jester Lord" });
