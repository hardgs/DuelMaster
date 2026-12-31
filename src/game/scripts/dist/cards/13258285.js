// GENERATED from 13258285.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(13258285, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your opponent's turn (Quick Effect): You can pay 600 LP; immediately after this effect resolves, Synchro Summon 1 \"P.U.N.K.\" Synchro Monster using monsters you control as material.",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: (g) => {
    },
  });
}, { name: "Ukiyoe-P.U.N.K. Sharakusai" });
