// GENERATED from 16272453.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16272453, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control a \"Ninjitsu Art\" card: Destroy as many other \"Ninjitsu Art\" cards you control as possible, then draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["ninjitsu art"],
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Armor Ninjitsu Art of Alchemy" });
