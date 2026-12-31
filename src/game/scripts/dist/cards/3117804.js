// GENERATED from 3117804.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(3117804, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card is Normal or Special Summoned: You can change its battle position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Superheavy Samurai Big Benkei" });
