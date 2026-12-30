// GENERATED from 35027493.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(35027493, (c) => {
  c.activate({
    speed: 2,
    description: "Tribute 1 DARK monster with 2000+ ATK: your opponent sends all monsters with 2000+ ATK from their hand to the GY, then sends the top 3 cards of their Deck to the GY.",
    condition: (g) => {
      return g.monsters(g.player).some((h) => {
        let $0, $1;
        return ((tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "dark") && (h.atk >= 2000));
      });
    },
    cost: async (g) => {
      let pool = g.monsters(g.player).filter((h) => {
        let $0, $1;
        return ((tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "dark") && (h.atk >= 2000));
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Tribute 1 DARK monster (2000+ ATK)",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.sendToGrave(ts[0], {
        reason: "tribute",
      });
    },
    operation: (g) => {
      let hand = g.hand(g.opponentOf(g.player)).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tonum((T($1 = (T($0 = truthy(h.baseAtk)) ? h.baseAtk : $0)) ? $1 : 0)) >= 2000) : $2);
      });
      if (T(truthy(len(hand)))) {
        g.discard(hand);
      }
      g.mill(g.opponentOf(g.player), 3);
    },
  });
}, { name: "Deck Devastation Virus" });
