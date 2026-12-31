// GENERATED from 60912752.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(60912752, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "phase_start",
    description: "When there are no Spell Cards in your Graveyard, neither player can conduct their Battle Phase.",
    operation: (g) => {
    },
  });
}, { name: "D.D. Borderline" });
