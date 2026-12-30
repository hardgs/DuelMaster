// GENERATED from 89310929.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89310929, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Return it to the hand, and this card gains 500 ATK until the End Phase.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Mist Valley Thunder Lord" });
