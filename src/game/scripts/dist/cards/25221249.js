// GENERATED from 25221249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25221249, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Battlewasp\" monster from your hand or Deck",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["battlewasp"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Battlewasp - Nest" });
