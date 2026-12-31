// GENERATED from 26311506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(26311506, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned: You can add up to 2 cards that mention \"Dark Time Wizard\" from your GY and/or banishment to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "The Legendary Insect Queen" });
