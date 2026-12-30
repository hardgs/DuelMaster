// GENERATED from 2460565.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(2460565, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: Special Summon 1 matching monster from your hand.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.hand(g.player, (h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 4) : $2);
      })[0])))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "hand",
        filter: (h) => {
          let $0, $1, $2;
          return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.level)) ? h.level : $0)) ? $1 : 0)) <= 4) : $2);
        },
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
        g.specialSummon(ts[0], {
          position: "attack",
        });
      }
    },
  });
}, { name: "Marauding Captain" });
