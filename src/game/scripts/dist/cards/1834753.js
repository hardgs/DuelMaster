// GENERATED from 1834753.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1834753, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 2000 Life Points to Special Summon 2 Level 3 Psychic-Type monsters from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Psychic",
            kind: "monster",
            level: 3,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Overdrive Teleporter" });
