// GENERATED from 96345184.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(96345184, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can reveal this card in your hand;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "revealSelf",
      }) === false)) {
        return false;
      }
      return true;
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
            names: ["sacred beast"],
            exclude: "infinity of the sacred beasts - raviel, lord of phantasms",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Infinity of the Sacred Beasts - Raviel, Lord of Phantasms" });
