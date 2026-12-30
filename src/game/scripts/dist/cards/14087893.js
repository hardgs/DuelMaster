// GENERATED from 14087893.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(14087893, (c) => {
  c.activate({
    speed: 1,
    description: "Target 1 face-up monster on the field; change it to face-down Defense Position.",
    condition: (g) => {
      return g.monsters("both").some((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
    },
    operation: async (g) => {
      let pool = g.monsters("both").filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Change 1 monster to face-down Defense",
      });
      if (T(truthy(len(ts)))) {
        g.changePosition(ts[0], "facedown");
      }
    },
  });
}, { name: "Book of Moon" });
