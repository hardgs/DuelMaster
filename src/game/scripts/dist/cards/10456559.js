// GENERATED from 10456559.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10456559, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card you control is destroyed by battle and sent to your Graveyard, you can add any \"T.A.D.P.O.L.E.\"(s) from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["t.a.d.p.o.l.e."],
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
}, { name: "T.A.D.P.O.L.E." });
