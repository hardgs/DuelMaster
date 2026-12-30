// GENERATED from 9484285.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9484285, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Your opponent's monsters cannot target monsters for attacks, except this one.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Squeeze, the Full Moon of Raise Moon - JACKPOT!" });
