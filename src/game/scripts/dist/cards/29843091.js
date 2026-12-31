// GENERATED from 29843091.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29843091, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 3 \"Ojama Tokens\" (Beast-Type/LIGHT/Level 2/ATK 0/DEF 1000) to your opponent's field in Defense Position. They cannot be Tributed for a Tribute Summon, and each time 1 is destroyed, its controller takes 300 damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Ojama Tokens",
        atk: 0,
        def: 0,
        level: 2,
        attribute: "LIGHT",
        pos: "defense",
      });
    },
  });
}, { name: "Ojama Trio" });
