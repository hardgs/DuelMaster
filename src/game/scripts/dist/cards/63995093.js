// GENERATED from 63995093.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(63995093, (c) => {
  c.activate({
    speed: 1,
    description: "Special Summon 1 matching monster from your deck with 500 or less ATK.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.deck(g.player, (h) => {
        let $0, $1, $2, $3;
        return (T($3 = h.isMonster()) ? (tonum((T($2 = (((T($0 = ((h.baseAtk != null) && h.baseAtk)) ? $0 : h.atk) != null) && (T($1 = ((h.baseAtk != null) && h.baseAtk)) ? $1 : h.atk))) ? $2 : 0)) <= 500) : $3);
      })[0])))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "deck",
        filter: (h) => {
          let $0, $1, $2, $3;
          return (T($3 = h.isMonster()) ? (tonum((T($2 = (((T($0 = ((h.baseAtk != null) && h.baseAtk)) ? $0 : h.atk) != null) && (T($1 = ((h.baseAtk != null) && h.baseAtk)) ? $1 : h.atk))) ? $2 : 0)) <= 500) : $3);
        },
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0], {
          position: "attack",
        });
      }
    },
  });
}, { name: "Machine Duplication" });
