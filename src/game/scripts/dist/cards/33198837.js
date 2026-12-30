// GENERATED from 33198837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(33198837, (c) => {
  c.quick({
    description: "When a Spell Card is activated: send the top 2 cards of your Deck to the GY; negate the activation and destroy it.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isSpell());
    },
    cost: (g) => {
      g.mill(g.player, 2);
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Naturia Beast" });
