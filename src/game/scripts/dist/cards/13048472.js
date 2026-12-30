// GENERATED from 13048472.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(13048472, (c) => {
  c.activate({
    description: "Add 1 pre-preparation of rites card from your Deck to your hand.",
    condition: (g) => {
      return !(!(T(truthy(g.deck(g.player, (h) => {
        let $0;
        return (T($0 = [["pre-preparation of rites"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? h.isSpell() : $0);
      })[0]))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "deck",
        filter: (h) => {
          let $0;
          return (T($0 = [["pre-preparation of rites"]].some((nm) => {
            return h.name.toLowerCase().includes(nm);
          })) ? h.isSpell() : $0);
        },
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        if (true) {
          g.shuffle(g.player);
        }
      }
    },
  });
}, { name: "Pre-Preparation of Rites" });
