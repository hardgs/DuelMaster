// GENERATED from 16964437.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16964437, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 DARK Spellcaster-Type monster from your Deck with ATK less than or equal to the damage you took.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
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
}, { name: "Dark Horizon" });
