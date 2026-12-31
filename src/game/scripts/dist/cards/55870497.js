// GENERATED from 55870497.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(55870497, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "phase_start",
    description: "If you activate a \"Bamboo Sword\" card while this card is already face-up in your Spell & Trap Zone: You can skip your opponent's next Main Phase 1.",
    operation: (g) => {
    },
  });
}, { name: "Burning Bamboo Sword" });
