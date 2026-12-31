// GENERATED from 20436034.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(20436034, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only equip this card to a monster on your side of the field. Decrease the ATK and DEF of a monster equipped with this card by 500 points. In addition, all the monsters on your opponent's side of the field can only attack the monster equipped with this card, if they attack.",
    operation: (g) => {
    },
  });
}, { name: "Ring of Magnetism" });
