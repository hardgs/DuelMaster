// GENERATED from 37480144.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(37480144, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 monster in your Main Monster Zone; move that target to another of your Main Monster Zones.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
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
}, { name: "Column Switch" });
