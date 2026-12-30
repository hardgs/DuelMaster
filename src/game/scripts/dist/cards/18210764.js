// GENERATED from 18210764.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18210764, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 face-up Level 1 Pendulum Monster from your Extra Deck, except \"Pendulumucho\", but banish it when it leaves the field.",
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
            names: ["pendulumucho"],
            exclude: "pendulumucho",
            level: 1,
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
}, { name: "Pendulumucho" });
