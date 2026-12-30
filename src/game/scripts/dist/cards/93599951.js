// GENERATED from 93599951.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93599951, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate that attack, and select another face-up monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Dark Spirit of the Silent" });
