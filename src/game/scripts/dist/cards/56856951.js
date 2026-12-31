// GENERATED from 56856951.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56856951, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate by sending 2 cards from your hand to the Graveyard while your opponent has more than 3000 Life Points. Inflict 2000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card is in the Graveyard, you can add it to your hand instead of conducting your normal draw during your Draw Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Meteor Flare" });
