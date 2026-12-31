// GENERATED from 60682203.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(60682203, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can only be activated at the start of Main Phase 1. Until your next turn, you and your opponent cannot play or Set any Spell or Trap Cards.",
    operation: (g) => {
    },
  });
}, { name: "Cold Wave" });
