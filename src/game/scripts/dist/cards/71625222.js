// GENERATED from 71625222.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(71625222, (c) => {
  c.ignition({
    description: "Once per turn: toss a coin and call it. Right: destroy all opponent monsters. Wrong: this card is destroyed and you take 5000 damage (approximation).",
    limit: {
      count: 1,
    },
    operation: (g) => {
      if ((g.random(2) === 0)) {
        g.log("Coin call is right!");
        g.destroy(g.monsters(g.opponentOf(g.player)));
      } else {
        g.log("Coin call is wrong!");
        g.destroy(g.card);
        g.damage(g.player, 5000);
      }
    },
  });
}, { name: "Time Wizard" });
