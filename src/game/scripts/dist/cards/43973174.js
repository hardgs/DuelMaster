// GENERATED from 43973174.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(43973174, (c) => {
  c.activate({
    speed: 1,
    description: "Special Summon 1 matching monster from your GY.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.grave(g.player, (h) => {
        return h.isMonster();
      })[0])))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "grave",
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
          position: "attack",
        });
      }
    },
  });
}, { name: "The Flute of Summoning Dragon" });
