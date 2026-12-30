// GENERATED from 64697231.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(64697231, (c) => {
  c.activate({
    speed: 2,
    description: "If your opponent has 4+ cards in their hand: look at their hand, return 1 Monster to its owner's hand/deck.",
    condition: (g) => {
      return ((len(g.hand(g.opponentOf(g.player))) >= 4) && g.hand(g.opponentOf(g.player)).some((h) => {
        return h.isMonster();
      }));
    },
    operation: async (g) => {
      let pool = g.hand(g.opponentOf(g.player)).filter((h) => {
        return h.isMonster();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Return 1 Monster to their hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Trap Dustshoot" });
