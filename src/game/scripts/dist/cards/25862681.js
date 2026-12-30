// GENERATED from 25862681.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(25862681, (c) => {
  c.ignition({
    description: "Once per turn: Special Summon 1 Level 4 or lower monster from your hand.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && g.hand(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 4) : $2);
      }));
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.hand(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 4) : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster from your hand",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Ancient Fairy Dragon" });
