// GENERATED from 73698349.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(73698349, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, it is changed to Defense Position at the end of the Battle Phase. You cannot change this battle position until the end of your next turn.",
    operation: (g) => {
    },
  });
}, { name: "Giant Orc" });
