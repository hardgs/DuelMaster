// GENERATED from 91781589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(91781589, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    description: "During your opponent's Standby Phase: You can activate this card; there is no Battle Phase this turn.",
    condition: (g) => {
      return ((g.phase === "standby") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: (g) => {
    },
  });
}, { name: "Thunder of Ruler" });
