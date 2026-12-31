// GENERATED from 35268887.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35268887, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the End Phase this turn, Special Summon 1 \"Ghost Token\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) in Defense Position for each time you took effect damage this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Ghost",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
        pos: "defense",
      });
    },
  });
}, { name: "Damage Translation" });
