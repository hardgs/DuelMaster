// GENERATED from 52687916.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(52687916, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: banish 1 card from the opponent's hand (random), 1 from their field and 1 from their GY.",
    operation: (g) => {
      let hand = g.hand(g.opponentOf(g.player));
      if (T(truthy(len(hand)))) {
        g.banish(idx(hand, (g.random(len(hand)) + 1)));
      }
      let f = g.monsters(g.opponentOf(g.player)).sort((a, b) => {
        return (b.atk - a.atk);
      })[0];
      if (T(truthy(f))) {
        g.banish(f);
      }
      let gy = g.grave(g.opponentOf(g.player));
      if (T(truthy(len(gy)))) {
        g.banish(idx(gy, len(gy)));
      }
    },
  });
}, { name: "Trishula, Dragon of the Ice Barrier" });
