// GENERATED from 70046172.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(70046172, (c) => {
  c.activate({
    speed: 1,
    description: "Target 1 face-up monster on the field; it gains 700 ATK until the end of this turn.",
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
        title: "Boost 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.modifyStat(ts[0], {
          atk: 700,
        }, {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Rush Recklessly" });
