// GENERATED from 87814728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87814728, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate that attack.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Magnet Warrior Sigma Minus" });
