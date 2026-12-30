// GENERATED from 12632096.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12632096, (c) => {
  c.ignition({
    range: ["monster"],
    description: "monsters you control cannot attack your opponent directly for the rest of this turn, except this card, also for each Material detached",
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
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            exclude: "this card",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Neo Galaxy-Eyes Cipher Dragon" });
