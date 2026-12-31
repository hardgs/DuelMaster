// GENERATED from 60709218.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60709218, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"Dark Magician\": Special Summon 1 \"Dark Magician Girl\" from your hand, Deck, or GY, then, you can Set 1 \"Dark Magic Attack\", \"Dark Burning Attack\", \"Dark Burning Magic\", or \"Dark Magic Twin Burst\" directly from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["dark magician girl"],
            kind: "monster",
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
}, { name: "Bond Between Teacher and Student" });
