// GENERATED from 37322745.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37322745, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you negate the activation of a card your opponent controls, you can add 1 Level 3 or lower \"Naturia\" monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["naturia"],
            kind: "monster",
            levelMax: 3,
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
}, { name: "Naturia Forest" });
