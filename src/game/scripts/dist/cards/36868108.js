// GENERATED from 36868108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36868108, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the effects of all Equip Cards on the field during the turn this card is activated.",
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
}, { name: "Armored Glass" });
