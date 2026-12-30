// GENERATED from 89914395.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(89914395, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "it can make a second attack during each Battle Phase this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["aesir"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
}, { name: "Divine Relic Mjollnir" });
