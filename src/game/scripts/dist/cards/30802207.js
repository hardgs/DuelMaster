// GENERATED from 30802207.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30802207, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Neither player can target \"Exosister\" monsters you control with effects of monsters that were Special Summoned from the GY. If you Xyz Summon an \"Exosister\" monster: You can declare 1 card name; negate the activated effects and effects on the field of cards with that original name, until the end of ",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Exosister Carpedivem" });
