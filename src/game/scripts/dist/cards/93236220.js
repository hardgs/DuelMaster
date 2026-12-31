// GENERATED from 93236220.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(93236220, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Banish 1 face-up monster you control (until the End Phase), then target 1 face-up monster your opponent controls; that target loses ATK/DEF equal to the original ATK/DEF of that banished monster.",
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
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "World Legacy Clash" });
