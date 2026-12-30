// GENERATED from 92826944.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(92826944, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Banish this card from your GY: Special Summon 1 zombie monster from your GY.",
    condition: (g) => {
      let $0;
      return (T($0 = g.grave(g.player).some((h) => {
        let $0, $1, $2, $3;
        return (T($3 = (T($0 = h.isMonster()) ? (h.uid !== g.card.uid) : $0)) ? (tostr((T($2 = (T($1 = truthy(h.race)) ? h.race : $1)) ? $2 : "")).toLowerCase() === "zombie") : $3);
      })) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    cost: (g) => {
      g.banish(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1, $2, $3;
        return (T($3 = (T($0 = h.isMonster()) ? (h.uid !== g.card.uid) : $0)) ? (tostr((T($2 = (T($1 = truthy(h.race)) ? h.race : $1)) ? $2 : "")).toLowerCase() === "zombie") : $3);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster from your GY",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Mezuki" });
