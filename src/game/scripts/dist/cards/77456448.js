// GENERATED from 77456448.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77456448, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy all face-up Spells your opponent controls.",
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
            faceUp: true,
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
}, { name: "Spell Shattering Sword" });
