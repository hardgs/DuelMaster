// GENERATED from 33508719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(33508719, (c) => {
  c.trigger({
    event: "flipped",
    description: "FLIP: Both players discard their entire hands, then draw 5 cards.",
    operation: (g) => {
      let $0;
      $0 = [g.player, g.opponentOf(g.player)];
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const p = $0[$i3];
        let hand = g.hand(p);
        if (T(truthy(len(hand)))) {
          g.discard(hand, {
            reason: "effect",
          });
        }
        g.draw(p, 5);
      }
    },
  });
}, { name: "Morphing Jar" });
