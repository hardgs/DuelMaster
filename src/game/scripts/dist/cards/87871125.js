// GENERATED from 87871125.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(87871125, (c) => {
  c.trigger({
    event: "special_summoned",
    description: "If a monster is Summoned to a zone this card points to: add 1 FIRE monster from your GY to your hand.",
    condition: (g) => {
      return g.grave(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "fire") : $2);
      });
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "fire") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 FIRE monster to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Salamangreat Sunlight Wolf" });
