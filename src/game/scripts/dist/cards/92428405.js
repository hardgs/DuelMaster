// GENERATED from 92428405.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(92428405, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Pay half your LP;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLpHalf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["supreme king z-arc"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.quick({
    range: ["spell"],
    speed: 2,
    description: "Special Summon up to 1 each \"Pendulum Dragon\", \"Xyz Dragon\", \"Synchro Dragon\", and \"Fusion Dragon\" monsters from your hand, Deck, Extra Deck, and/or GY.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "spell",
      });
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
            names: ["pendulum dragon"],
          },
          n: {
            min: 0,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Soul of the Supreme King" });
