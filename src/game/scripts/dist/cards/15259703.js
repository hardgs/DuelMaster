// GENERATED from 15259703.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(15259703, (c) => {
  c.activate({
    stays: true,
    description: "Activate by paying 1000 LP.",
    condition: (g) => {
      return (g.lp(g.player) > 1000);
    },
    cost: (g) => {
      g.damage(g.player, 1000, {
        reason: "cost",
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Toon World" });
