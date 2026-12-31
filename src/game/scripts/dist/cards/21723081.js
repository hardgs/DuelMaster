// GENERATED from 21723081.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21723081, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You must control \"XYZ-Dragon Cannon\", or a Fusion Monster that lists \"XYZ-Dragon Cannon\" as material, to activate this card's effect. This card's effect depends on whose turn it is.\n● Your turn: You can target 1 of your banished Union monsters; place it on the bottom of your Deck, and if you do, dra",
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
        pos: "bottom",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "XYZ Hyper Cannon" });
