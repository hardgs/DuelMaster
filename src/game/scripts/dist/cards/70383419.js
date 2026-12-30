// GENERATED from 70383419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70383419, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Virakam, the Divine Spirit of Artifice\" or 1 \"Gamma Summon\" from your Deck to your hand",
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
            attribute: "DIVINE",
            names: ["virakam, the divine spirit of artifice"],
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
}, { name: "Invoked Baybarron" });
