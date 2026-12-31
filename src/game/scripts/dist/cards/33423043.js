// GENERATED from 33423043.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(33423043, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Declare 1 card name. Look at your opponent's hand, and if they have the declared card in their hand, remove that 1 card from play. If they do not have the declared card in their hand, remove 1 random card in your hand from play.",
    operation: (g) => {
    },
  });
}, { name: "D.D. Designator" });
