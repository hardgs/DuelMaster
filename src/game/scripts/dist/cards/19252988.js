// GENERATED from 19252988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(19252988, (c) => {
  c.activate({
    speed: 3,
    description: "When your opponent activates a Trap Card during the Battle Phase: Negate the activation, and if you do, destroy it.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isTrap());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Trap Jammer" });
