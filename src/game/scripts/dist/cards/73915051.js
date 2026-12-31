// GENERATED from 73915051.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73915051, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon 4 \"Sheep Tokens\" (Beast/EARTH/Level 1/ATK 0/DEF 0) in Defense Position. They cannot be Tributed for a Tribute Summon. You cannot Summon other monsters the turn you activate this card (but you can Normal Set).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 4,
        name: "Sheep Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
        pos: "defense",
      });
    },
  });
}, { name: "Scapegoat" });
