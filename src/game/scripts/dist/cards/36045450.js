// GENERATED from 36045450.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(36045450, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "its ATK becomes 3000 until the end of this turn, also for the rest of this turn after this card resolves, other Spellcaster monsters you control cannot attack.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          pos: "attack",
          race: "Spellcaster",
          atkMin: 2,
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 3000,
      });
    },
  });
}, { name: "Magicians Unite" });
