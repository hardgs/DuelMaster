// GENERATED from 36468556.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(36468556, (c) => {
  c.activate({
    description: "Inflict 500 damage to your opponent.",
    operation: (g) => {
      g.damage(g.opponentOf(g.player), 500);
    },
  });
}, { name: "Ceasefire" });
