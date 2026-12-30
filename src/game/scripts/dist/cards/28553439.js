// GENERATED from 28553439.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(28553439, (c) => {
  c.activate({
    speed: 1,
    description: "Special Summon 1 spellcaster monster from your GY.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.grave(g.player, (h) => {
        let $0, $1;
        return ((tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "spellcaster") && h.isMonster());
      })[0])))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "grave",
        filter: (h) => {
          let $0, $1;
          return ((tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "spellcaster") && h.isMonster());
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
}, { name: "Magical Dimension" });
