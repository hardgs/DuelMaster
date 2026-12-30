// GENERATED from 77421977.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77421977, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "That monster gains 800 ATK, also all monsters your opponent controls must attack that monster you control, if able.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 800,
        def: 0,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "A.I. Shadow" });
