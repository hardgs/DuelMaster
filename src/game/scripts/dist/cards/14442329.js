// GENERATED from 14442329.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14442329, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Normal Summon 1 Tuner during your Main Phase each turn, in addition to your Normal Summon/Set (you can only gain this effect once per turn). Each \"Kewl Tune Loudness War\" you control gains 3300 ATK while your opponent has a Tuner in their field or GY. You can Tribute 1 Tuner; add to your han",
    condition: (g) => {
      return ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "JJ \"Kewl Tune\"" });
