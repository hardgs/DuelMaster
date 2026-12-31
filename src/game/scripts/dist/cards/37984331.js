// GENERATED from 37984331.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(37984331, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If the only monsters on the field are this card you control and 4 \"Forbidden One\" Normal Monsters with different names, your opponent wins the Duel.",
    operation: (g) => {
    },
  });
}, { name: "True Exodia" });
