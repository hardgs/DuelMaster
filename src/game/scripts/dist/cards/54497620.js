// GENERATED from 54497620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54497620, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can send this card from your hand to the Graveyard and select any number of face-up \"Morphtronic\" monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Gadget Driver" });
