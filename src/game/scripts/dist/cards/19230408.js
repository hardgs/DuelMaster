// GENERATED from 19230408.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(19230408, (c) => {
  c.activate({
    speed: 1,
    description: "Target 1 face-up monster on the field; destroy it (skip Draw Phase not simulated).",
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
        title: "Destroy 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Offerings to the Doomed" });
