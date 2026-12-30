// GENERATED from 23002292.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(23002292, (c) => {
  c.activate({
    speed: 3,
    description: "When your opponent activates a Trap Card: Negate the activation, and if you do, Set that card face-down, then they can Set 1 other Trap directly from their Deck. For the rest of this turn after this card resolves, your opponent cannot activate Trap Cards. You can activate this card from your hand by paying half your LP.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isTrap());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Red Reboot" });
