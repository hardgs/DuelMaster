// GENERATED from 95281259.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(95281259, (c) => {
  c.activate({
    description: "Target 1 warrior monster in your GY; add it to your hand.",
    condition: (g) => {
      return g.grave(g.player).some((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "warrior") : $2);
      });
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "warrior") : $2);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 monster from your GY to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "The Warrior Returning Alive" });
