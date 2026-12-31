// GENERATED from 81994591.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(81994591, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 \"Koa'ki Meiru\" card from your Deck to your hand, except \"Diamond Core of Koa'ki Meiru\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["koa'ki meiru"],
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
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "You can banish this card from your Graveyard; for the rest of this turn, \"Koa'ki Meiru\" monsters you control cannot be destroyed.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Diamond Core of Koa'ki Meiru" });
