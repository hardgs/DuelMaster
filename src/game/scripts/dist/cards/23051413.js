// GENERATED from 23051413.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23051413, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, during the Battle Step or Damage Step of this card's attack, when your opponent activates a card or effect, you can select 1 \"Naturia\" monster in your Graveyard. Special Summon that monster from the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Naturia Stag Beetle" });
