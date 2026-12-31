// GENERATED from 49808196.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49808196, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When you Tribute this card for the Tribute Summon of a DARK monster, Special Summon 3 \"Metabo Tokens\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Metabo Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
        pos: "defense",
      });
    },
  });
}, { name: "Metabo Globster" });
