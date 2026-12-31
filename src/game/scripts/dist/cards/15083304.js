// GENERATED from 15083304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15083304, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Draw 3 cards, then discard 2 cards including at least 1 \"Danger!\" card, or, if you have no \"Danger!\" cards in your hand, show your entire hand and shuffle it into the Deck. Zone\" per turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 2,
        filter: {
          names: ["danger!"],
        },
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Danger! Zone" });
