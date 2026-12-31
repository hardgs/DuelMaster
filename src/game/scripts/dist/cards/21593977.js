// GENERATED from 21593977.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(21593977, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is sent from the Monster Zone to the GY: You can activate 1 Trap Card from your hand this turn. You can only use this effect of \"Makyura the Destructor\" once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Makyura the Destructor" });
