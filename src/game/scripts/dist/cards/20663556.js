// GENERATED from 20663556.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(20663556, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 monster to Special Summon 1 \"Frog\" monster from your Deck, except \"Frog the Jam\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["frog"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "\"Frog\" monsters, except \"Frog the Jam\", cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        names: [" monsters, except "],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Substitoad" });
