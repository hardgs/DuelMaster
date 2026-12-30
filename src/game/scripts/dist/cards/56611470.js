// GENERATED from 56611470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(56611470, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 2,
          max: 2,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["artifact"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Artifacts Unleashed" });
