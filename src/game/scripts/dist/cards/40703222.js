// GENERATED from 40703222.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40703222, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Tribute 1 face-up \"Kuriboh\"; Special Summon as many \"Kuriboh Tokens\" (Fiend/DARK/Level 1/ATK 300/DEF 200) as possible, in Defense Position. They cannot be Tributed for a Tribute Summon.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "as many \"Kuriboh Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
        pos: "defense",
      });
    },
  });
}, { name: "Multiply" });
