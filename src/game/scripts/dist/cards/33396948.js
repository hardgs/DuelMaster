// GENERATED from 33396948.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(33396948, (c) => {
  c.trigger({
    event: "added_to_hand",
    mandatory: true,
    description: "If you have all 5 pieces of Exodia in your hand: you win the duel instantly.",
    condition: (g) => {
      let $0;
      if (!(T(truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))))) {
        return false;
      }
      let parts = ["right leg", "left leg", "right arm", "left arm", "forbidden one"];
      let hand = g.hand(g.player).map((h) => {
        return h.name.toLowerCase();
      });
      return parts.every((p) => {
        return hand.some((nm) => {
          return nm.includes(p);
        });
      });
    },
    operation: (g) => {
      g.log("EXODIA - OBLITERATE! Instant win.");
      g.damage(g.opponentOf(g.player), Math.max(1, g.lp(g.opponentOf(g.player))));
    },
  });
}, { name: "Exodia the Forbidden One" });
