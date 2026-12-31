// GENERATED from 45974017.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(45974017, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase: Take 1000 damage.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Dark Contract with the Yamimakai" });
