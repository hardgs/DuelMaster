// GENERATED from 88095331.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88095331, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card on the field is Tributed: You can Special Summon 1 \"Evolsaur\" monster from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["evolsaur"],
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
}, { name: "Evoltile Najasho" });
