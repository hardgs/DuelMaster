// GENERATED from 60431417.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(60431417, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control \"Punishment Dragon\": Target 1 \"Judgment Dragon\" in your GY; add it to your hand, then send the top 4 cards of your Deck to the GY.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["judgment dragon"],
          race: "Dragon",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 4,
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this card is sent from the Deck to the GY by a \"Lightsworn\" monster's effect: You can target 1 \"Punishment Dragon\" in your GY; add it to your hand, then banish the top 4 cards of your Deck.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["punishment dragon"],
          race: "Dragon",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Twilight Twin Dragons" });
