// GENERATED from 11596936.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11596936, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand. Destroy all face-down Spell and Trap Cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "spelltrap",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Reckoned Power" });
