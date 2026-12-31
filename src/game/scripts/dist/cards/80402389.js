// GENERATED from 80402389.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(80402389, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "destroyed",
    description: "When a face-up Insect monster is destroyed by battle or card effect and sent to the GY: Its controller can add 1 Insect monster with the same Level as the destroyed monster from their Deck to their hand.",
    operation: (g) => {
    },
  });
}, { name: "Verdant Sanctuary" });
