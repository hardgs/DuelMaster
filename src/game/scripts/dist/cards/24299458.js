// GENERATED from 24299458.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24299458, (c) => {
  c.activate({
    speed: 3,
    description: "Send any number of other cards from your hand and/or field to the GY; choose that many Effect Monsters your opponent controls, and until the end of this turn, their ATK is halved, also their effects are negated. In response to this card's activation, your opponent cannot activate cards, or the effects of cards, with the same original type (Monster/Spell/Trap) as the cards sent to the GY to activate this card. You can only activate 1 \"Forbidden Droplet\" per turn.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isTrap());
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: false,
      });
    },
  });
}, { name: "Forbidden Droplet" });
