// GENERATED from 82833574.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82833574, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "(This card is always treated as an \"Artmage\" card.)\nYour activated \"Medius\" monsters' effects cannot be negated. If you have a \"Power Patron\" monster in your GY: You can banish 1 Fusion, Synchro, or Xyz Monster from your GY, and declare 1 \"Ars Magna\" Link Monster Card name that has not been declared",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ars Magna Academic Arcane Apparition Acropolis" });
