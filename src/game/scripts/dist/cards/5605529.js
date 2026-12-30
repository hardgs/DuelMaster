// GENERATED from 5605529.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5605529, (c) => {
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
    },
  });
  c.activate({
    range: ["hand"],
    description: "you can place 1 card from your hand on the bottom of the Deck, then draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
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
    description: "you can add 1 \"Vaalmonica\" Spell/Trap from your Deck to your hand, except \"Vaalmonica Scelta\".",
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
            names: ["vaalmonica"],
            exclude: "deck",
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
}, { name: "Vaalmonica Scelta" });
