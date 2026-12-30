// GENERATED from 89463537.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(89463537, (c) => {
  c.quick({
    range: ["hand"],
    description: "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned. You can discard this card, then target 1 \"Nekroz\" card in your GY, except \"Nekroz of Unicore\"; add it to your hand. You can only use this effect of \"Nekroz of Unicore\" once per turn. Negate the effects of face-up monsters on the field that were Special Summoned from the Extra Deck.",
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
}, { name: "Nekroz of Unicore" });
