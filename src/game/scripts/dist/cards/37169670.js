// GENERATED from 37169670.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37169670, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Hyper Psychic Blaster\" from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            race: "Psychic",
            names: ["hyper psychic blaster"],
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
}, { name: "Hyper Psychic Blaster/Assault Mode" });
