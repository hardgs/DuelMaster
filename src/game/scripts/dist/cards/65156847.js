// GENERATED from 65156847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(65156847, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your End Phase, if you control another face-up \"Flamvell\" monster, select 1 card in your opponent's Graveyard and remove it from play.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Neo Flamvell Garuda" });
