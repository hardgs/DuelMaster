// GENERATED from 96914272.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(96914272, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned this way, you can activate 1 of these effects: ● Increase the Level of this card by the Level of the Beast-Type monster.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Egotistical Ape" });
