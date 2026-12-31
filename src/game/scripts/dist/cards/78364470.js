// GENERATED from 78364470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(78364470, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    description: "During the turn this card was Normal Summoned, you can Normal Summon 1 \"Constellar\" monster in addition to your Normal Summon/Set. (You can only gain this effect once per turn.)",
    operation: (g) => {
    },
  });
}, { name: "Constellar Pollux" });
