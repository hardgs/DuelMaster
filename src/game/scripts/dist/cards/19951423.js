// GENERATED from 19951423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(19951423, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"S-Force\" monster from your Deck to your hand, except \"S-Force Signify\", then if your opponent controls a monster in this card's column",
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
            names: ["s-force"],
            exclude: "s-force signify",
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
  c.ignition({
    range: ["monster"],
    description: "you can draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.continuous({
    stat: {
      atk: 1000,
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
            names: ["s-force"],
          },
        },
      });
    },
    description: "You can make all \"S-Force\" monsters you control gain 1000 ATK.",
  });
}, { name: "S-Force Signify" });
