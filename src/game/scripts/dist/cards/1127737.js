// GENERATED from 1127737.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(1127737, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a monster is Xyz Summoned: The Summoning player takes 500 damage. During each player's End Phase, the turn player takes 500 damage if they control a face-up Xyz Monster.",
    operation: (g) => {
    },
  });
}, { name: "Sargasso the D.D. Battlefield" });
