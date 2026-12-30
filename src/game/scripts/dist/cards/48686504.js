// GENERATED from 48686504.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(48686504, (c) => {
  c.ignition({
    description: "Send/Tribute this card: Special Summon 1 matching monster(s) from your Deck.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) >= 1) && g.deck(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "plant") : $2);
      }));
    },
    limit: {
      count: 1,
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let $0;
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "plant") : $2);
      });
      if ((len(pool) < 1)) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster(s) from Deck",
      });
      $0 = ts;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const t = $0[$i3];
        g.specialSummon(t, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Lonefire Blossom" });
