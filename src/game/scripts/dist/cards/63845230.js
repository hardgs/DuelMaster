// GENERATED from 63845230.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63845230, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "at the start of the Damage Step, if this card battles an opponent's monster: You can banish that opponent's monster, face-down.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Eater of Millions" });
