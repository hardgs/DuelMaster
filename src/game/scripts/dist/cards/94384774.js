// GENERATED from 94384774.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(94384774, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Once per Chain, if an Effect Monster(s) is Special Summoned (except during the Damage Step): You can target 1 of them; Special Summon 1 \"Shinsen Token\" (Aqua/WATER/Level 3/ATK 0/DEF 0) to its controller's opponent's field in Defense Position. Once per Battle Phase, at the start of the Battle Phase: ",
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
        name: "Shinsen",
        atk: 0,
        def: 0,
        level: 3,
        attribute: "WATER",
        pos: "defense",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Ebisu",
        atk: 0,
        def: 0,
        level: 7,
        attribute: "WATER",
      });
    },
  });
}, { name: "Ebisu Shinsen Matsuri" });
