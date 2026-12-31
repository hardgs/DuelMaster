// GENERATED from 20138923.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20138923, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when your opponent activates a Quick-Play Spell Card. Select 1 card on the field and destroy it.",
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
}, { name: "Anti-Magic Prism" });
