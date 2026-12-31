// GENERATED from 37953640.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(37953640, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is used as a Synchro Material Monster, all the other Synchro Material Monsters must be Fish-Type.",
    operation: (g) => {
    },
  });
}, { name: "Royal Swamp Eel" });
