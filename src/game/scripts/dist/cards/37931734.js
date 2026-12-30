// GENERATED from 37931734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37931734, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "your opponent draws 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "Generaider Boss Fight" });
