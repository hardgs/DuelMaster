// GENERATED from 15248873.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(15248873, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "activated",
    description: "If your opponent controls a card in their Field Zone and you do not: Activate 1 Field Spell Card from your Deck. You can only activate 1 \"Pop-Up\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Pop-Up" });
