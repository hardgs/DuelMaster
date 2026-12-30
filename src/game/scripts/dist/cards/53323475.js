// GENERATED from 53323475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53323475, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Add it to your hand.",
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
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Puppet Shark" });
