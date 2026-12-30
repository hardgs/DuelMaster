// GENERATED from 56252810.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56252810, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy all monsters you control and Special Summon 1 \"/Assault Mode\" monster from your Graveyard, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["/assault mode"],
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Assault Revival" });
