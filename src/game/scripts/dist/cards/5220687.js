// GENERATED from 5220687.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(5220687, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: You can Special Summon 1 Level 3 or lower Beast-Type monster from your Deck in face-down Defense Position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Beast",
            kind: "monster",
            levelMax: 3,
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
}, { name: "Super-Nimble Mega Hamster" });
