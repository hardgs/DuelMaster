// GENERATED from 56514812.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(56514812, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When control of this face-up card changes, its new controller discards 1 random card.",
    operation: (g) => {
    },
  });
}, { name: "Kunoichi" });
