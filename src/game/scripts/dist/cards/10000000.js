// GENERATED from 10000000.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(10000000, (c) => {
  c.ignition({
    description: "Tribute 2 monsters: destroy all monsters your opponent controls.",
    condition: (g) => {
      return ((len(g.monsters(g.player).filter((h) => {
        return (h.uid !== g.card.uid);
      })) >= 2) && (len(g.monsters(g.opponentOf(g.player))) > 0));
    },
    limit: {
      count: 1,
    },
    cost: async (g) => {
      let $0;
      let pool = g.monsters(g.player).filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if ((len(pool) < 2)) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 2,
        max: 2,
        title: "Tribute 2 monster(s)",
      });
      if ((len(ts) < 2)) {
        return false;
      }
      $0 = ts;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const t = $0[$i3];
        g.sendToGrave(t, {
          reason: "tribute",
        });
      }
    },
    operation: (g) => {
      g.destroy(g.monsters(g.opponentOf(g.player)));
    },
  });
}, { name: "Obelisk the Tormentor" });
