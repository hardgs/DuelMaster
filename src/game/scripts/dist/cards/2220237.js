// GENERATED from 2220237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(2220237, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "After this card is Special Summoned, you take no effect damage for the rest of this turn. Once per turn, if you would take battle or effect damage, you take no damage. Cannot be used as Link Material. You can only control 1 \"Secure Gardna\".",
    operation: (g) => {
    },
  });
}, { name: "Secure Gardna" });
