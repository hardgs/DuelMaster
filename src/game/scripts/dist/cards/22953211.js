// GENERATED from 22953211.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22953211, (c) => {
  c.ignition({
    range: ["monster"],
    description: "3 monsters, including a Token\nWhen this card destroys an opponent's monster by battle: You can Special Summon 1 \"Bellcat Token\" (Machine/WIND/Level 4/ATK 2000/DEF 2000) in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Bellcat",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "WIND",
        pos: "defense",
      });
    },
  });
}, { name: "Bellcat Fighter" });
