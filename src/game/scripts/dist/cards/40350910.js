// GENERATED from 40350910.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40350910, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Neither player can destroy Set Spell and Trap Cards on the field until your opponent's next End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "spelltrap",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Timidity" });
