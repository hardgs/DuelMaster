// GENERATED from 85909450.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85909450, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack your opponent directly.",
    props: ["direct_attack"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases: Detach 1 Xyz Material from this card.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Harpie's Pet Phantasmal Dragon" });
