// GENERATED from 34507039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(34507039, (c) => {
  c.activate({
    speed: 3,
    description: "When a Trap Card is activated: Negate the activation, and if you do, shuffle that card into the Deck.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isTrap());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
      if (T(truthy(g.chainLink.card))) {
        g.toDeck(g.chainLink.card, {
          position: "shuffle",
        });
      }
    },
  });
}, { name: "Wiretap" });
