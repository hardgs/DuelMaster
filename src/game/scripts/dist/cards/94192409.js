// GENERATED from 94192409.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(94192409, (c) => {
  c.activate({
    speed: 2,
    description: "Target 1 monster on the field; return it to the hand.",
    condition: (g) => {
      return (len(g.monsters("both")) > 0);
    },
    operation: async (g) => {
      let pool = g.monsters("both");
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Return 1 monster to the hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Compulsory Evacuation Device" });
