// GENERATED from 12986778.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12986778, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If the only face-up monsters on the field are 2 \"Meklord\" monsters: Draw 2 cards. You cannot conduct your Battle Phase the turn you activate this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Boon of the Meklord Emperor" });
