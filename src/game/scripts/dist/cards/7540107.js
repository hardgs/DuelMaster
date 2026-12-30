// GENERATED from 7540107.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(7540107, (c) => {
  c.continuous({
    stat: {
      atk: 200,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "any",
            names: ["gouki"],
          },
        },
      });
    },
    description: "You can make all \"Gouki\" monsters you control gain 200 ATK.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Gouki\" card from your Deck to your hand, except \"Gouki Guts\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
            names: ["gouki"],
            exclude: "gouki guts",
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
}, { name: "Gouki Guts" });
