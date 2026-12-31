// GENERATED from 63875853.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(63875853, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If your LP is higher than your opponent's, switch your LP with your opponent.",
    condition: (g) => {
      return (g.lp(g.player) > g.lp(g.opponent));
    },
    operation: (g) => {
    },
  });
}, { name: "Trading Places" });
