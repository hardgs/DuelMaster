// GENERATED from 56111151.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56111151, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a card(s) is sent from the field to the GY, place 1 Kaiju Counter on this card for each sent card (max. 5).",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Kaiju",
        n: 1,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, while 3 or more Kaiju Counters are on this card: You can add 1 \"Kaiju\" monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["kaiju"],
            kind: "monster",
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
    range: ["hand", "set"],
    speed: 1,
    description: "If this card would be destroyed by a card effect, you can remove 1 Kaiju Counter from this card instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "remove",
        kind: "Kaiju",
        n: 1,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Kyoutou Waterfront" });
