// GENERATED from 19501924.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(19501924, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target up to 2 Pendulum Monsters you control; place those targets in your Pendulum Zones.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 2,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Pendulum Transfer" });
