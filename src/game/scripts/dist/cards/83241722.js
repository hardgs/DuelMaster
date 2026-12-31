// GENERATED from 83241722.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(83241722, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "One time, during the rest of this turn, if either player(s) rolls a die (or dice), you can have the player(s) re-roll. (You can only gain this effect once per turn.)",
    operation: (g) => {
    },
  });
}, { name: "Dice Re-Roll" });
