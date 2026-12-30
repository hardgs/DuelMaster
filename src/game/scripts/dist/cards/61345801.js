// GENERATED from 61345801.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61345801, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add 2 \"Shaddoll\" cards from your Deck to your hand of different types (Monster, Spell, or Trap) from the revealed card and each other",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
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
            names: ["shaddoll"],
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Void Unleashing" });
