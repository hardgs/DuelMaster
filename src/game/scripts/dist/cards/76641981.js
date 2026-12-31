// GENERATED from 76641981.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(76641981, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 monster your opponent controls and 1 \"T.G.\" monster you control; switch control of both monsters.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          names: ["t.g."],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "TG1-EM1" });
