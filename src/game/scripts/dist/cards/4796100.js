// GENERATED from 4796100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(4796100, (c) => {
  c.trigger({
    event: "destroyed",
    description: "When this card is destroyed: Special Summon 1 matching monster from your GY.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = truthy((T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.freeMonsterZones(g.player) > 0) : $1))) ? g.grave(g.player).some((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("berfomet") : $0);
      }) : $2);
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? h.name.toLowerCase().includes("berfomet") : $0);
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
}, { name: "Chimera the Flying Mythical Beast" });
