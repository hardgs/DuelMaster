// GENERATED from 74839123.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(74839123, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "return it to the Extra Deck.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["frightfur"],
          isFusion: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Frightfur Sanctuary" });
