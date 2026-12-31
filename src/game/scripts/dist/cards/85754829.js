// GENERATED from 85754829.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(85754829, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each Worm Counter on it.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
}, { name: "Worm Gulse" });
