// GENERATED from 80101899.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(80101899, (c) => {
  c.activate({
    speed: 2,
    description: "Banish 1 Normal Trap from your Deck, then add a copy of it from your Deck to your hand (Set-from-Deck approximated).",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        return h.isTrap();
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isTrap()) ? (h.name.toLowerCase() !== "trap trick") : $0);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Banish 1 Normal Trap from your Deck",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.banish(ts[0]);
      let copy = g.deck(g.player).find((h) => {
        return (h.id === ts[0].id);
      });
      if (T(truthy(copy))) {
        g.toHand(copy);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Trap Trick" });
