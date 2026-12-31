// GENERATED from 76382116.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(76382116, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Tribute any number of \"Generaider\" monsters and/or Machine monsters; Special Summon, from your hand, in Defense Position, exactly that many \"Generaider\" monsters and/or Machine monsters, all with different names from each other and from the Tributed monsters.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["generaider"],
          race: "Machine",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Dovelgus, Generaider Boss of Iron" });
