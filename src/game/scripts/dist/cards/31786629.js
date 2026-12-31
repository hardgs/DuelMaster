// GENERATED from 31786629.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(31786629, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can discard this card; add up to 2 \"Thunder Dragon\" from your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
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
            names: ["thunder dragon"],
            race: "Dragon",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Thunder Dragon" });
