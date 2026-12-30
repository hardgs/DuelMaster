// GENERATED from 87046457.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87046457, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "It gains 1000 ATK while this card is face-up on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Overdoom Line" });
