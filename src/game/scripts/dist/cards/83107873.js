// GENERATED from 83107873.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(83107873, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Discard this card: Special Summon 1 matching monster from your GY or banishment.",
    condition: (g) => {
      let $0;
      return (T($0 = g.grave(g.player).some((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("thunder dragon") : $0);
      })) ? $0 : g.banished(g.player).some((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("thunder dragon") : $0);
      }));
    },
    cost: (g) => {
      g.discard(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) < 1)) {
        return;
      }
      let pool = aconcat(g.grave(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("thunder dragon") : $0);
      }), g.banished(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("thunder dragon") : $0);
      })).filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 matching monster",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Thunder Dragonhawk" });
