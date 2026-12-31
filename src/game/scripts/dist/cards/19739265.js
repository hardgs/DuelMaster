// GENERATED from 19739265.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(19739265, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 monster you control and 1 monster your opponent controls; apply the following effect on each monster, depending on its battle position.",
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
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Face-up: Change it to face-down Defense Position.", "Face-down: Change it to face-up Defense Position."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "facedown",
        });
      }
    },
  });
}, { name: "Sol and Luna" });
