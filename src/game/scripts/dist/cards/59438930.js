// GENERATED from 59438930.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(59438930, (c) => {
  c.quick({
    range: ["hand"],
    description: "When a monster on the field activates its effect, or when a Spell/Trap that is already face-up on the field activates its effect (Quick Effect): You can send this card from your hand or field to the GY; destroy that card on the field. You can only use this effect of \"Ghost Ogre & Snow Rabbit\" once per turn.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && !(!(T(truthy(g.chainLink.card)))));
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: (g) => {
      if ((((g.chainLink.card.location === "monster") || (g.chainLink.card.location === "spell")) || (g.chainLink.card.location === "field"))) {
        g.destroy(g.chainLink.card);
      }
    },
  });
}, { name: "Ghost Ogre & Snow Rabbit" });
