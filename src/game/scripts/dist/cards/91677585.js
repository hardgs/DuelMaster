// GENERATED from 91677585.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(91677585, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During your Battle Phase: Target 1 face-up Xyz Monster that attacked this turn; it can make a second attack during this Battle Phase. If it does so using this effect, your opponent cannot activate cards or effects until the end of the Damage Step.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          isXyz: true,
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        dur: "end_turn",
      });
    },
  });
}, { name: "Hi-Five the Sky" });
