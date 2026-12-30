// GENERATED from 24361622.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24361622, (c) => {
  c.ignition({
    description: "Tribute 1 monster: Special Summon 1 Dragon monster from your hand or Deck in Defense Position.",
    condition: (g) => {
      let $0;
      return ((g.freeMonsterZones(g.player) > 0) && (T($0 = g.hand(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      })) ? $0 : g.deck(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      })));
    },
    limit: {
      count: 1,
    },
    cost: async (g) => {
      let pool = aconcat(g.hand(g.player).filter((h) => {
        return h.isMonster();
      }), g.monsters(g.player));
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Tribute 1 monster",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.sendToGrave(ts[0], {
        reason: "tribute",
      });
    },
    operation: async (g) => {
      let pool = aconcat(g.hand(g.player), g.deck(g.player)).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 Dragon",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0], {
          position: "defense",
        });
      }
    },
  });
}, { name: "Hieratic Seal of the Heavenly Spheres" });
