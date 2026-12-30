// GENERATED from 1686814.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1686814, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Power Tool\" Synchro Monster or 1 Level 7 or 8 Dragon-Type Synchro Monster from your Extra Deck.",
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
            race: "Dragon",
            names: ["power tool"],
            level: 7,
            isSynchro: true,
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
}, { name: "Ultimaya Tzolkin" });
