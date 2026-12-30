// GENERATED from 74131780.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(74131780, (c) => {
  c.ignition({
    description: "Tribute this card: destroy 1 monster on the field.",
    condition: (g) => {
      return (len(g.monsters("both").filter((h) => {
        return (h.uid !== g.card.uid);
      })) > 0);
    },
    limit: {
      count: 1,
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "tribute",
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
}, { name: "Exiled Force" });
