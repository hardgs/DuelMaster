// GENERATED from 47829960.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(47829960, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each card removed, until the end of your opponent's next turn.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
}, { name: "Chaosrider Gustaph" });
