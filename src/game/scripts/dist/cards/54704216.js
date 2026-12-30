// GENERATED from 54704216.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(54704216, (c) => {
  c.activate({
    description: "Inflict 500 damage to your opponent.",
    operation: (g) => {
      g.damage(g.opponentOf(g.player), 500);
    },
  });
}, { name: "Nightmare Wheel" });
