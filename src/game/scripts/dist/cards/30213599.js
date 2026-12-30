// GENERATED from 30213599.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(30213599, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 other face-up \"Gravekeeper's\" monster to target 1 card your opponent controls;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
          names: ["gravekeeper's"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Gravekeeper's Descendant" });
