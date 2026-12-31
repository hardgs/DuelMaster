// GENERATED from 43385557.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43385557, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases: Gain 600 LP for each Psychic-Type monster you currently control.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Magical Android" });
