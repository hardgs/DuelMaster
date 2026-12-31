// GENERATED from 8687195.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(8687195, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When attacked by your opponent's monster, select another 1 of your Monster Cards and designate it as the attack's target, then calculate damage.",
    operation: (g) => {
    },
  });
}, { name: "Dreamsprite" });
