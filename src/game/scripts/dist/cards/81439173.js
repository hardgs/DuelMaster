// GENERATED from 81439173.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(81439173, (c) => {
  c.activate({
    description: "Send 1 monster from your Deck to the GY.",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        return h.isMonster();
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.isMonster();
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
}, { name: "Foolish Burial" });
