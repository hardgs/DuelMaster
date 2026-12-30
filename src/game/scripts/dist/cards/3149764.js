// GENERATED from 3149764.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(3149764, (c) => {
  c.activate({
    speed: 3,
    description: "When a Spell/Trap Card is activated that targets exactly 1 Zombie monster on the field (and no other cards): Negate the activation, and if you do, destroy it.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isTrap());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Tutan Mask" });
