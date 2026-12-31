// GENERATED from 23516703.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(23516703, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Neither player can Summon more than two times per turn. (Negated Summons count toward this limit. Negated cards/effects that would Summon do not count.)",
    operation: (g) => {
    },
  });
}, { name: "Summon Limit" });
