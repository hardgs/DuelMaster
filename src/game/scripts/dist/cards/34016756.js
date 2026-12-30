// GENERATED from 34016756.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(34016756, (c) => {
  c.activate({
    description: "Target 2 face-up monsters: halve the ATK of 1 and add that lost ATK to the other (until end of turn).",
    condition: (g) => {
      return (len(g.monsters("both").filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      })) >= 2);
    },
    operation: async (g) => {
      let pool = g.monsters("both").filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      });
      let a = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Halve 1 monster's ATK",
      });
      if (!(T(truthy(len(a))))) {
        return;
      }
      let b = await g.selectCards({
        from: pool.filter((h) => {
          return (h.uid !== a[0].uid);
        }),
        min: 1,
        max: 1,
        title: "Add the lost ATK to 1 monster",
      });
      if (!(T(truthy(len(b))))) {
        return;
      }
      let half = Math.floor((a[0].atk / 2));
      g.modifyStat(a[0], {
        atk: (-half),
      }, {
        duration: "end_turn",
      });
      g.modifyStat(b[0], {
        atk: half,
      }, {
        duration: "end_turn",
      });
    },
  });
}, { name: "Riryoku" });
