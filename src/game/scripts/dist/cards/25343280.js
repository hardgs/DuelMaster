// GENERATED from 25343280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25343280, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon up to 4 Level 2 or lower Zombie-Type Normal Monsters from your Graveyard.",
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
            race: "Zombie",
            levelMax: 2,
            isNormal: true,
          },
          n: {
            min: 0,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Spirit of the Pharaoh" });
