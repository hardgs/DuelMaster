// GENERATED from 39123673.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39123673, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, negate the effects of that many face-up cards your opponent controls, and if you do that, destroy those cards.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Spell Power Attainment" });
