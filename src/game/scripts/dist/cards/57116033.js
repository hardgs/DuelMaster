// GENERATED from 57116033.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(57116033, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "If this card on the field is destroyed and sent to the GY: For the rest of this turn, you take no battle damage.",
    operation: (g) => {
    },
  });
}, { name: "Winged Kuriboh" });
