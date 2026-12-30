// GENERATED from 97268402.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(97268402, (c) => {
  c.quick({
    range: ["hand"],
    description: "During your opponent's Main Phase (Quick Effect): You can send this card from your hand to the GY, then target 1 Effect Monster your opponent controls; negate the effects of that face-up monster your opponent controls, until the end of this turn.",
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
}, { name: "Effect Veiler" });
