// GENERATED from 97697678.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97697678, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While this card is face-up on the field, you can select and add 1 \"Alien\" card from your Deck to your hand instead of conducting your normal draw during your Draw Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["alien"],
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
}, { name: "Flying Saucer Muusik'i" });
