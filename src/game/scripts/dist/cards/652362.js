// GENERATED from 652362.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(652362, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 Level 4 or lower \"Alien\" monster from your Graveyard.",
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
            names: ["alien"],
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Alien Ammonite" });
