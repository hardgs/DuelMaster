// GENERATED from 51773900.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(51773900, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can only be activated at the start of Main Phase 1. During the Main Phases and Battle Phase of this turn, neither player can Summon monsters.",
    operation: (g) => {
    },
  });
}, { name: "Calming Magic" });
