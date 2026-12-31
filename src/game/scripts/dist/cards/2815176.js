// GENERATED from 2815176.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(2815176, (c) => {
  c.quick({
    range: ["grave", "banished"],
    speed: 2,
    description: "Once per opponent's turn (Quick Effect): You can target 1 of your \"Vaalmonica\" Normal Spells/Traps that is banished or in your GY; apply that card's activation effect.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "me",
        filter: {
          names: ["vaalmonica"],
          kind: "spelltrap",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Zebufera, Vaalmonican Hallow Heathen" });
