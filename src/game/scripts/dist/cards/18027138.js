// GENERATED from 18027138.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18027138, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon 3 \"Hippo Tokens\" (Beast-Type/EARTH/Level 1/ATK 0/DEF 0), but they cannot be Tributed. You cannot Special Summon monsters from the Extra Deck while a \"Hippo Token\" is in a Monster Zone. For the rest of this turn after this card resolves, monsters your opponent controls cannot target mo",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Hippo Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Hippo Carnival" });
