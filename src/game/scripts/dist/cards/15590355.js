// GENERATED from 15590355.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15590355, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can reveal 1 \"Libromancer\" Ritual Monster in your hand: Special Summon 1 \"Fire Token\" (Cyberse/FIRE/ATK 0/DEF 0) with the same Level as the revealed monster. While you control that Token, you cannot Special Summon monsters, except \"Libromancer\" monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Fire",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "FIRE",
      });
    },
  });
}, { name: "Libromancer Realized" });
