// GENERATED from 59537380.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(59537380, (c) => {
  c.ignition({
    description: "Special Summon 1 Dragon monster from your Extra Deck (approximation).",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.extraDeck(g.player, (h) => {
        let $0, $1;
        return ((tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") && h.isMonster());
      })[0])))));
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "extra",
        filter: (h) => {
          let $0, $1, $2;
          return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
        },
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
}, { name: "Guardragon Agarpain" });
