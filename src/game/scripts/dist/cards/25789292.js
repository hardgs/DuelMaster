// GENERATED from 25789292.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(25789292, (c) => {
  c.activate({
    speed: 3,
    description: "Target 1 face-up monster on the field; until the end of this turn, that target gains 400 ATK, but its effects are negated.",
    condition: (g) => {
      return (!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player));
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Forbidden Chalice" });
