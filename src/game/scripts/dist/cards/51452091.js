// GENERATED from 51452091.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(51452091, (c) => {
  c.activate({
    speed: 3,
    description: "Negate all other Trap effects on the field.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isTrap());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Royal Decree" });
