// GENERATED from 75292259.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(75292259, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "If this card targets an opponent's face-up Attack Position monster for an attack, and that monster is not destroyed by the battle, this card can attack the same monster again in a row. This effect can only be used twice per turn.",
    operation: (g) => {
    },
  });
}, { name: "Great Poseidon Beetle" });
