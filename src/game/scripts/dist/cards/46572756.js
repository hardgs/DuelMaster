// GENERATED from 46572756.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46572756, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When this face-up card on the field is destroyed and sent to the Graveyard, you can select 2 \"Genex\" monsters from your Graveyard, and return them to the Deck.",
    operation: async (g) => {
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
}, { name: "R-Genex Ultimum" });
