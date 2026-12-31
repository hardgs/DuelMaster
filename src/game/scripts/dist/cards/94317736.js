// GENERATED from 94317736.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(94317736, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Main Phase 2: The turn player can activate this effect; they gain 500 LP, and until the end of this turn apply these effects.",
    operation: (g) => {
    },
  });
}, { name: "Hidden Springs of the Far East" });
