// GENERATED from 52963531.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52963531, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can Special Summon 1 face-up \"Odd-Eyes\" Pendulum Monster from your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            faceUp: true,
            names: ["odd-eyes"],
            typeInc: "Pendulum",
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
}, { name: "Performapal Splashmammoth" });
