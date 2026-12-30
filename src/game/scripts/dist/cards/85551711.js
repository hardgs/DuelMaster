// GENERATED from 85551711.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85551711, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 DARK Spellcaster-Type monster from your hand or Deck",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            race: "Spellcaster",
            attribute: "DARK",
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
}, { name: "Ebon High Magician" });
