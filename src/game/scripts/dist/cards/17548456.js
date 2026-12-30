// GENERATED from 17548456.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(17548456, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: Special Summon 1 matching monster from your grave.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.grave(g.player, (h) => {
        let $0, $1;
        return ((tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "tuner") && h.isMonster());
      })[0])))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "grave",
        filter: (h) => {
          let $0, $1;
          return ((tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "tuner") && h.isMonster());
        },
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster from your grave",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0], {
          position: "attack",
        });
      }
    },
  });
}, { name: "Jurrac Meteor" });
