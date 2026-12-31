// GENERATED from 37318031.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37318031, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy Spell/Trap Cards equal to the number of \"Elemental HERO\" cards you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["elemental hero"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "R - Righteous Justice" });
