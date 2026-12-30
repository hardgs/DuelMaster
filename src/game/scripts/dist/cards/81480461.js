// GENERATED from 81480461.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(81480461, (c) => {
  c.ignition({
    description: "Once per turn: target 1 opponent monster; toss 3 coins, destroy it on 2+ heads.",
    condition: (g) => {
      return (len(g.monsters(g.opponentOf(g.player))) > 0);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.monsters(g.opponentOf(g.player));
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Target 1 opponent monster",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      let heads = len([g.random(2), g.random(2), g.random(2)].filter((x) => {
        return (x === 0);
      }));
      g.log(("Coins: " + heads + " heads"));
      if ((heads >= 2)) {
        g.destroy(ts[0]);
      } else {
        g.log("The monster survived.");
      }
    },
  });
}, { name: "Barrel Dragon" });
