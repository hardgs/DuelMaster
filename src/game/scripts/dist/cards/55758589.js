// GENERATED from 55758589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55758589, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is Normal or Flip Summoned: Destroy all Set cards your opponent controls.",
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
}, { name: "Photon Wyvern" });
