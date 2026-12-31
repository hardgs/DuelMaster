// GENERATED from 22419772.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22419772, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Tribute this face-up card to return 1 Spell Card sent to your Graveyard by your opponent's card effect during this turn to the bottom of your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "opponent",
          where: "grave",
          filter: {
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Fairy Guardian" });
