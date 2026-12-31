// GENERATED from 78658564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(78658564, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, it is changed to Defense Position at the end of the Battle Phase, and its battle position cannot be changed until the End Phase of your next turn.",
    operation: (g) => {
    },
  });
}, { name: "Goblin Attack Force" });
