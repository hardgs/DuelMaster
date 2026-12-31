// GENERATED from 91500017.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91500017, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 \"Toon World\", or 1 card that specifically lists the card \"Toon World\" in its text, from your Deck to your hand, except \"Toon Bookmark\". If a \"Toon World(s)\" you control would be destroyed by card effect, you can banish this card from your GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["toon world"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "banish",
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
}, { name: "Toon Bookmark" });
