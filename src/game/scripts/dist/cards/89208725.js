// GENERATED from 89208725.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(89208725, (c) => {
  c.activate({
    description: "Take 1 Field Spell from your Deck and add it to your hand (activate-later approximation).",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        return h.isFieldSpell();
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.isFieldSpell();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Take 1 Field Spell",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Metaverse" });
