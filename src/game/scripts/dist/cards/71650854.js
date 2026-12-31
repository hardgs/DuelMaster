// GENERATED from 71650854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(71650854, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate this card at the start of your Main Phase 1 or 2. During each player's Main Phase 1, monsters on the field cannot be destroyed by their opponent's card effects, also neither player can target monsters their opponent controls. You cannot activate or Set Field Spell Cards.",
    operation: (g) => {
    },
  });
}, { name: "Magical Mid-Breaker Field" });
