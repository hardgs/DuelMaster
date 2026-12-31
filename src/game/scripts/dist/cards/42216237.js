// GENERATED from 42216237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(42216237, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each of your opponent's banished cards.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "banished",
          filter: [],
        }, g)));
      },
    },
  });
}, { name: "Angel of Zera" });
