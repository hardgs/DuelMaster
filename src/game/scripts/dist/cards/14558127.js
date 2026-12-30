// GENERATED from 14558127.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(14558127, (c) => {
  c.quick({
    range: ["hand"],
    description: "When a card or effect is activated that includes any of these effects (Quick Effect): You can discard this card; negate that effect.\r",
    condition: (g) => {
      return (!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player));
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Ash Blossom & Joyous Spring" });
