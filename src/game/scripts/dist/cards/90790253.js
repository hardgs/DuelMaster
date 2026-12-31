// GENERATED from 90790253.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(90790253, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your End Phase: You can change the battle position of this card.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Little-Winguard" });
