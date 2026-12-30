// GENERATED from 23784496.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23784496, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gain 500 LP for each \"Abyss Actor\" monster you control.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Abyss Script - Opening Ceremony" });
