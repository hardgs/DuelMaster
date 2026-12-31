// GENERATED from 70391588.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(70391588, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When a Synchro Monster(s) is Special Summoned: Target 1 of them; Special Summon 1 \"Siphon Token\" (Spellcaster-Type/DARK/Level 1/ATK 0/DEF 0). Its Level becomes that monster's current Level and that monster's Level becomes 1.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Siphon",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
      });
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
        value: 1,
        dur: "permanent",
      });
    },
  });
}, { name: "Star Siphon" });
