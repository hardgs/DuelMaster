// GENERATED from 99351431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(99351431, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can only be activated during Main Phase 1. Select 1 face-up monster on the field. Each time the selected monster inflicts Battle Damage to your opponent's Life Points this turn, your opponent discards 1 random card.",
    operation: (g) => {
    },
  });
}, { name: "The Secret of the Bandit" });
