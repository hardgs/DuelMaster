// GENERATED from 92170894.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92170894, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Performapal\" monster from your Deck to your hand, except a Pendulum Monster.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["performapal"],
            exclude: "a pendulum monster",
            typeInc: "Pendulum",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Performapal Longphone Bull" });
