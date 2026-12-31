// GENERATED from 80495985.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80495985, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is Normal or Flip Summoned: You can add 1 \"Photon Sabre Tiger\" from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["photon sabre tiger"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If you do not control another \"Photon Sabre Tiger\", this card loses 800 ATK.",
    stat: {
      atk: -800,
    },
  });
}, { name: "Photon Sabre Tiger" });
