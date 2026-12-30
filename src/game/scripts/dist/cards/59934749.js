// GENERATED from 59934749.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(59934749, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: add 1 warrior card from your Deck to your hand.",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        return [["warrior"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        });
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return [["warrior"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        });
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 warrior card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Isolde, Two Tales of the Noble Knights" });
