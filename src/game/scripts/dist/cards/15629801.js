// GENERATED from 15629801.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(15629801, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 Synchro Monster you control; Special Summon 1 \"Waltz Token\" with the current Type, Attribute, Level, ATK and DEF of that monster. Neither player takes any battle damage from attacks involving this Token.",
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
          isSynchro: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Waltz",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Battle Waltz" });
