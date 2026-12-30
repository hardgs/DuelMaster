// GENERATED from 43994202.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(43994202, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can add 3 monsters with the same name as each other from your Deck to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          isToken: true,
        },
        n: {
          min: 3,
          max: 3,
        },
      });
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
            exclude: "deck",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Subsurface Stage Divers" });
