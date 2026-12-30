// GENERATED from 41620959.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(41620959, (c) => {
  c.activate({
    description: "Send 1 dragon monster from your Deck to the GY.",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        return h.isMonster();
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1, $2, $3;
        return (T($3 = h.isMonster()) ? (T($2 = tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase().includes("dragon")) ? $2 : h.name.toLowerCase().includes("dragon")) : $3);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Send 1 monster from Deck to GY",
      });
      if (T(truthy(len(ts)))) {
        g.sendToGrave(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Dragon Shrine" });
