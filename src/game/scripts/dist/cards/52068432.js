// GENERATED from 52068432.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52068432, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned, without using any Level 9 monsters. You can only use each of these effects of \"Nekroz of Trishula\" once per turn.\n● When a card or effect is activated that targets a \"Nekroz\" monster(s) you control (Quick Effect",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Nekroz of Trishula" });
