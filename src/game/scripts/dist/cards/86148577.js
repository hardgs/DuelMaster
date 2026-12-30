// GENERATED from 86148577.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(86148577, (c) => {
  c.ignition({
    description: "Once per duel: Special Summon 1 Dragon monster from your Extra Deck in Defense Position.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && g.extraDeck(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      }));
    },
    limit: {
      count: 1,
      per: "duel",
    },
    operation: async (g) => {
      let pool = aconcat(g.extraDeck(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      }), g.hand(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      }), g.deck(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon") : $2);
      }));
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
        if ((ts[0].location === "deck")) {
          g.shuffle(g.player);
        }
        g.specialSummon(ts[0], {
          position: "defense",
        });
      }
    },
  });
}, { name: "Guardragon Elpy" });
