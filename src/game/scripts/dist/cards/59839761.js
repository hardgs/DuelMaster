// GENERATED from 59839761.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59839761, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control a \"Blackwing\" monster: Destroy all face-down Spells and Traps your opponent controls. If you control exactly 3 \"Blackwing\" monsters, you can activate this card from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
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
}, { name: "Delta Crow - Anti Reverse" });
