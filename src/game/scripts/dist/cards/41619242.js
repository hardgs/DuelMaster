// GENERATED from 41619242.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(41619242, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of the following effects.",
    operation: (g) => {
    },
  });
}, { name: "Scareclaw Straddle" });
