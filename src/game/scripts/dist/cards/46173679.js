// GENERATED from 46173679.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46173679, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon 2 \"Doomsday Tokens\" (Fiend/DARK/Level 1/ATK 0/DEF 0) in Defense Position. They cannot be Tributed for a Tribute Summon, unless it is for a DARK monster. You cannot Summon other monsters the turn you activate this card (but you can Normal Set).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Doomsday Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
        pos: "defense",
      });
    },
  });
}, { name: "Fires of Doomsday" });
