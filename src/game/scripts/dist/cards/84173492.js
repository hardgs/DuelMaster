// GENERATED from 84173492.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(84173492, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, it is changed to Defense Position at the end of the Battle Phase. This card's battle position cannot be changed until the end of your next turn, except with a card effect.",
    operation: (g) => {
    },
  });
}, { name: "Indomitable Fighter Lei Lei" });
