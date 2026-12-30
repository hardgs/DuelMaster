// GENERATED from 63977008.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(63977008, (c) => {
  c.trigger({
    event: "summoned",
    description: "When this card is Normal Summoned: Special Summon 1 Level 2 or lower monster from your GY in Defense Position.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = truthy((T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.freeMonsterZones(g.player) > 0) : $1))) ? g.grave(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 2) : $2);
      }) : $2);
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 2) : $2);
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
        g.specialSummon(ts[0], {
          position: "defense",
        });
      }
    },
  });
}, { name: "Junk Synchron" });
