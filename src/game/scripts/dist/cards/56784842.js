// GENERATED from 56784842.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(56784842, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "tribute_summoned",
    mandatory: true,
    description: "When this card is Tribute Summoned, it gains the following effect: ● The effects of Effect Monsters cannot be activated.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Angel O7" });
