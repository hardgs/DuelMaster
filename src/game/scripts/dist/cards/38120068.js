// GENERATED from 38120068.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(38120068, (c) => {
  c.activate({
    description: "Discard 1 Level 8 monster; draw 2 cards.",
    condition: (g) => {
      return ((len(g.hand(g.player)) > 0) && g.canDraw(g.player, 2));
    },
    cost: async (g) => {
      let pool = g.hand(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) >= 8) : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Discard 1 card",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.discard(ts[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.draw(g.player, 2);
    },
  });
}, { name: "Trade-In" });
