// GENERATED from 20065549.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(20065549, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "All face-up monsters, except for Effect Monsters, are unaffected by other Spell effects.",
    operation: (g) => {
    },
  });
}, { name: "Non-Spellcasting Area" });
