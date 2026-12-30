// GENERATED from 42193638.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42193638, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gain 500 LP",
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
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Vaalmonica Versare" });
