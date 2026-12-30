// GENERATED from 71036835.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71036835, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Spell/Trap from your Deck to your hand that lists the card \"Kuriboh\" in its text.",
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
            names: ["kuriboh"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Kuribee" });
