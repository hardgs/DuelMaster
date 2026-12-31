// GENERATED from 21454943.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(21454943, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When a Psychic-Type monster you control battles, during the Damage Step you can pay Life Points in multiples of 100 (max. 500) to have the monster it's battling lose that much ATK and DEF, until the End Phase.",
    operation: (g) => {
    },
  });
}, { name: "Psychic Commander" });
