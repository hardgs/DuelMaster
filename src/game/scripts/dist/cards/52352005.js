// GENERATED from 52352005.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(52352005, (c) => {
  c.ignition({
    description: "Tribute 1 \"x-saber\" monster: discard 1 random card from your opponent's hand.",
    condition: (g) => {
      let $0;
      return (T($0 = g.monsters(g.player).some((h) => {
        let $0;
        return (T($0 = h.name.toLowerCase().includes("x-saber")) ? (h.uid !== g.card.uid) : $0);
      })) ? (len(g.hand(g.opponentOf(g.player))) > 0) : $0);
    },
    limit: {
      count: 1,
    },
    cost: (g) => {
      let pool = g.monsters(g.player).filter((h) => {
        let $0;
        return (T($0 = h.name.toLowerCase().includes("x-saber")) ? (h.uid !== g.card.uid) : $0);
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      g.sendToGrave(pool[0], {
        reason: "tribute",
      });
    },
    operation: (g) => {
      let hand = g.hand(g.opponentOf(g.player));
      if (T(truthy(len(hand)))) {
        g.discard(idx(hand, (g.random(len(hand)) + 1)), {
          reason: "effect",
        });
      }
    },
  });
}, { name: "XX-Saber Gottoms" });
