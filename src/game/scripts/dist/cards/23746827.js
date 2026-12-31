// GENERATED from 23746827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(23746827, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase, if a monster(s) you control leaves the field by an opponent's monster effect, except by being destroyed: Activate 1 of these effects; ● End the Main Phase.",
    operation: (g) => {
    },
  });
}, { name: "Million-Century Ice Prison" });
