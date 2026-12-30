// GENERATED from 65496951.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65496951, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gain 500 LP",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "you can add 1 \"Vaalmonica\" card from your GY to your hand, except \"Vaalmonica Disarmonia\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["vaalmonica"],
            exclude: "vaalmonica disarmonia",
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
}, { name: "Vaalmonica Disarmonia" });
