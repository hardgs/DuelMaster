// GENERATED from 84121193.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84121193, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Codebreaker Zero Day\" from your hand, Deck, or GY, to any zone a Link Monster points to.",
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
            names: ["codebreaker zero day"],
            isLink: true,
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
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, but banish it when it leaves the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Codebreaker Virus Swordsman" });
