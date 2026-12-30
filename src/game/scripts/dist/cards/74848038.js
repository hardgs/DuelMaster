// GENERATED from 74848038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(74848038, (c) => {
  c.activate({
    description: "Discard 1 card, then target 1 monster in your GY; add it to your hand.",
    condition: (g) => {
      return ((len(g.hand(g.player)) > 0) && g.grave(g.player).some((h) => {
        return h.isMonster();
      }));
    },
    cost: async (g) => {
      let ts = await g.selectCards({
        from: g.hand(g.player),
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
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        return h.isMonster();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 monster from your GY to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Monster Reincarnation" });
