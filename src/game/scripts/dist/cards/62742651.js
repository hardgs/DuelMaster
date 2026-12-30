// GENERATED from 62742651.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62742651, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 monster from your Graveyard with ATK less than or equal to the damage you took.",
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
}, { name: "Armored Axon Kicker" });
