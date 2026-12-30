// GENERATED from 50321796.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(50321796, (c) => {
  c.ignition({
    description: "Discard up to 3 cards: return that many cards your opponent controls to the hand.",
    condition: (g) => {
      return ((len(g.hand(g.player)) > 0) && (len(g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      })) > 0));
    },
    limit: {
      count: 1,
    },
    cost: async (g) => {
      let ts = await g.selectCards({
        from: g.hand(g.player),
        min: 1,
        max: Math.min(3, len(g.hand(g.player))),
        title: "Discard up to 3 cards",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.setFlag(g.card, "brionacN", len(ts));
      g.discard(ts, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let k = (() => {
        let v_1 = g.flag(g.card, "brionacN");
        if (T(truthy(v_1))) {
          return v_1;
        } else {
          return 1;
        }
      })();
      let pool = g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: k,
        title: ("Return " + k + " card(s) to the hand"),
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Brionac, Dragon of the Ice Barrier" });
