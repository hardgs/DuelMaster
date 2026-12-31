// GENERATED from 40230018.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(40230018, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If you have no \"Spellbook\" Spell Cards in your Graveyard: Reveal 3 \"Spellbook\" Spell Cards with different names from your Deck, your opponent randomly adds 1 of them to your hand, and shuffle the rest back into your Deck. You can only activate 1 \"Spellbook Library of the Crescent\" per turn. You cann",
    operation: (g) => {
    },
  });
}, { name: "Spellbook Library of the Crescent" });
