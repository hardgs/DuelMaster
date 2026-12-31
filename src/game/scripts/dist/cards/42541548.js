// GENERATED from 42541548.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42541548, (c) => {
  c.ignition({
    range: ["hand"],
    description: "While this card is face-up on your side of the field, you can return 1 Normal Monster Card in your hand to the bottom of your Deck during your End Phase to draw 1 card from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
            isNormal: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Coach Goblin" });
