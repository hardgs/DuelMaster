// GENERATED from 63485233.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(63485233, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 face-up monster on the field and activate 1 of these effects; ● Increase that target's Level by 1.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Reduce that target's Level by 1."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: -1,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Star Changer" });
