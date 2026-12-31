// GENERATED from 92767273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(92767273, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 \"Performapal\" monster whose current ATK is different from its original ATK; it gains ATK equal to the difference until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          names: ["performapal"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Performapal Barracuda" });
