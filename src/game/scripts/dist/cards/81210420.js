// GENERATED from 81210420.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(81210420, (c) => {
  c.activate({
    speed: 2,
    description: "Special Summon 1 matching monster from your deck.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.deck(g.player, (h) => {
        return h.isMonster();
      })[0])))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "deck",
        filter: (h) => {
          return h.isMonster();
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
          position: "defense",
        });
      }
    },
  });
}, { name: "Magical Hats" });
