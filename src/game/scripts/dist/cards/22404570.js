// GENERATED from 22404570.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22404570, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon 1 \"Power Patron\" monster from your hand, face-up Extra Deck, or GY, then you can apply these effects in sequence, based on the number of different card types (Fusion, Synchro, or Xyz) you control.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Banish (face-down) 3 cards from the top of your opponent's Deck.", "2+: Banish (face-down) 1 card your opponent controls.", "3: Banish (face-down) 1 random card from your opponent's hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "deck",
            filter: {
              faceUp: false,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          faceDown: true,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "field",
            filter: {
              faceUp: false,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          faceDown: true,
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "hand",
            filter: {
              faceUp: false,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          faceDown: true,
        });
      }
    },
  });
}, { name: "Power Patron Shade of the Final Hour" });
