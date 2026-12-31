// GENERATED from 30707994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(30707994, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "tribute_summoned",
    mandatory: true,
    description: "When this card is Tribute Summoned: Roll a six-sided die, and this card gains ATK equal to the result x 200.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Maximum Six" });
