// GENERATED from 80604092.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(80604092, (c) => {
  c.ignition({
    range: ["spell"],
    description: "Pay 500 LP: Special Summon 1 monster from your hand (Normal Summon approximation).",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.lp(g.player) > 500) && g.hand(g.player).some((h) => {
        return h.isMonster();
      }))) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    limit: {
      count: 2,
    },
    cost: (g) => {
      g.damage(g.player, 500, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.hand(g.player).filter((h) => {
        return h.isMonster();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Summon 1 monster from your hand",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Ultimate Offering" });
