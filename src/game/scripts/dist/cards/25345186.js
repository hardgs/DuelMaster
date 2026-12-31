// GENERATED from 25345186.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(25345186, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can only be activated during Main Phase 1. All monsters on both sides of the field that have been involved in damage calculation are destroyed during the End Step of the turn.",
    operation: (g) => {
    },
  });
}, { name: "After the Struggle" });
