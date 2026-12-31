// GENERATED from 93104632.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93104632, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon 1 \"Security Token\" (Cyberse/LIGHT/Level 4/ATK 2000/DEF 2000) in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Security",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "LIGHT",
        pos: "defense",
      });
    },
  });
}, { name: "One-Time Passcode" });
