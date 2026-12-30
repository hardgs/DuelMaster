// GENERATED from 9411399.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(9411399, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Banish this card from your GY: Special Summon 1 destiny hero - malicious monster from your GY.",
    condition: (g) => {
      let $0;
      return (T($0 = g.grave(g.player).some((h) => {
        let $0, $1;
        return (T($1 = (T($0 = h.isMonster()) ? (h.uid !== g.card.uid) : $0)) ? h.name.toLowerCase().includes("destiny hero - malicious") : $1);
      })) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    cost: (g) => {
      g.banish(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1;
        return (T($1 = (T($0 = h.isMonster()) ? (h.uid !== g.card.uid) : $0)) ? h.name.toLowerCase().includes("destiny hero - malicious") : $1);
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
}, { name: "Destiny HERO - Malicious" });
