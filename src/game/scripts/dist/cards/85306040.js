// GENERATED from 85306040.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85306040, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, it is changed to Defense Position at the end of the Battle Phase, and its battle position cannot be changed until the end of your next turn.",
    operation: (g) => {
    },
  });
}, { name: "Goblin Elite Attack Force" });
