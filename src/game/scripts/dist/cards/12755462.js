// GENERATED from 12755462.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(12755462, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "When this card is Normal Summoned, Trap Cards cannot be activated.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Also, \"Trap Hole\" Trap Cards cannot be activated when a monster is Summoned, except \"Dark Trap Hole\".",
    props: ["negate_traps"],
  });
}, { name: "Goblin Pothole Squad" });
