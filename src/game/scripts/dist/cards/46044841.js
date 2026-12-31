// GENERATED from 46044841.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46044841, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this face-up card on the field is sent to the Graveyard, except by battle: You can Special Summon 1 \"Gusto\" monster from your Deck in face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["gusto"],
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
}, { name: "Gusto Falco" });
