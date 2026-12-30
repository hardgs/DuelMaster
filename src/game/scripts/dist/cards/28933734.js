// GENERATED from 28933734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(28933734, (c) => {
  c.trigger({
    event: "flipped",
    description: "FLIP: Add 1 matching card from your GY to your hand.",
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        return h.isTrap();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 card from your GY to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Mask of Darkness" });
