// GENERATED from 95492061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(95492061, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: add 1 matching card from your Deck to your hand.",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        return h.isRitual();
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.isRitual();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 matching card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Manju of the Ten Thousand Hands" });
