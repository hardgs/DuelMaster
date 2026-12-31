// GENERATED from 26563200.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(26563200, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When a \"Djinn\" Xyz Monster you control is attacking an opponent's monster, during the Damage Step: You can detach 1 Xyz Material from this card; the attacking monster's ATK is doubled until the End Phase. You can only use this effect of \"Muzurhythm the String Djinn\" once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Muzurhythm the String Djinn" });
