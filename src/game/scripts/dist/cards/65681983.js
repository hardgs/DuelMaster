// GENERATED from 65681983.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(65681983, (c) => {
  c.activate({
    speed: 3,
    description: "Declare 1 card name; banish 1 of that declared card from your Main Deck, and if you do, negate its effects, as well as the activated effects and effects on the field of cards with the same original name, until the end of this turn. You can only activate 1 \"Crossout Designator\" per turn.",
    condition: (g) => {
      return (!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player));
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Crossout Designator" });
