// GENERATED from 47325505.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(47325505, (c) => {
  c.activate({
    description: "Add 1 lower dinosaur card from your Deck to your hand.",
    condition: (g) => {
      return !(!(T(truthy(g.deck(g.player, (h) => {
        let $0, $1, $2, $3;
        return (T($3 = (T($0 = [["lower", "dinosaur"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? h.isMonster() : $0)) ? (tonum((T($2 = (T($1 = truthy(h.level)) ? h.level : $1)) ? $2 : 0)) <= 6) : $3);
      })[0]))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "deck",
        filter: (h) => {
          let $0, $1, $2, $3;
          return (T($3 = (T($0 = [["lower", "dinosaur"]].some((nm) => {
            return h.name.toLowerCase().includes(nm);
          })) ? h.isMonster() : $0)) ? (tonum((T($2 = (T($1 = truthy(h.level)) ? h.level : $1)) ? $2 : 0)) <= 6) : $3);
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
}, { name: "Fossil Dig" });
