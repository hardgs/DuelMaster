// GENERATED from 75622824.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(75622824, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Send 1 face-up \"The Tricky\" you control to the Graveyard; Special Summon \"Tricky Tokens\" (Spellcaster-Type/WIND/Level 5/ATK 2000/DEF 1200) in Defense Position, equal to the number of monsters your opponent controls. \"Tricky Tokens\" cannot declare an attack.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["the tricky"],
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Tricky Tokens",
        atk: 0,
        def: 0,
        level: 5,
        attribute: "WIND",
        pos: "defense",
      });
    },
  });
}, { name: "Tricky Spell 4" });
