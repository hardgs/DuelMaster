// GENERATED from 4807253.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(4807253, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "If this card is Normal or Special Summoned: Each player takes 500 damage.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
      g.damage(g.player, 500);
      g.damage(g.opponent, 500);
    },
  });
}, { name: "Performage Flame Eater" });
