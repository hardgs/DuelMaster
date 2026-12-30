// GENERATED from 31440046.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(31440046, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If sent to the GY as material: banish 1 card from your hand, then draw 1 card.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.event.from === "monster") : $1);
    },
    operation: (g) => {
      let hand = g.hand(g.player);
      if (T(truthy(len(hand)))) {
        g.banish(idx(hand, (g.random(len(hand)) + 1)));
      }
      if (g.canDraw(g.player, 1)) {
        g.draw(g.player, 1);
      }
    },
  });
}, { name: "Prank-Kids Rocksies" });
