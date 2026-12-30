// GENERATED from 50147815.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50147815, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Sacred Beast\" monster from your hand or GY in Defense Position, then if you control 2 or more \"Sacred Beast\" monsters whose original Levels are 10",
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
            pos: "defense",
            names: ["sacred beast"],
          },
          n: {
            min: 2,
            max: 99,
            minOnly: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    description: "you can negate the effects of 1 face-up card your opponent controls, and if you do, destroy it.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Sacred Beasts Combined Assault" });
