// GENERATED from 56506740.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(56506740, (c) => {
  c.activate({
    description: "Add 1 primite card from your Deck to your hand.",
    condition: (g) => {
      return !(!(T(truthy(g.deck(g.player, (h) => {
        return [["primite"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        });
      })[0]))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "deck",
        filter: (h) => {
          return [["primite"]].some((nm) => {
            return h.name.toLowerCase().includes(nm);
          });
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
}, { name: "Primite Lordly Lode" });
