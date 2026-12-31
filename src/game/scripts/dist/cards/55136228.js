// GENERATED from 55136228.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55136228, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target face-up \"Gladiator Beast\" monster you control gains 500 ATK until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["gladiator beast"],
            race: "Beast",
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "While this card is in your Graveyard, you can return 2 \"Gladiator Beast\" cards from your Graveyard to the Deck to return this card to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["gladiator beast"],
            race: "Beast",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Indomitable Gladiator Beast" });
