// GENERATED from 41628550.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(41628550, (c) => {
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
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Superheavy Samurai Blue Brawler" });
