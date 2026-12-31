// GENERATED from 50755.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(50755, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    description: "When a Spellcaster monster declares an attack: Each player Special Summons 1 Spellcaster monster with 2000 or less ATK from their Deck in Attack Position.",
    operation: (g) => {
    },
  });
}, { name: "Magician's Circle" });
