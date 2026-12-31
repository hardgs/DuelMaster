// GENERATED from 29330706.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(29330706, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each Equip Card equipped to this card.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
}, { name: "Armed Protector Dragon" });
