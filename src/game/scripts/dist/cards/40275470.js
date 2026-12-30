// GENERATED from 40275470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40275470, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy all Traps your opponent controls (if face-down",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "opponent",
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
}, { name: "Jinzo - Energy Shocker" });
