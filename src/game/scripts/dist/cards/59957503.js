// GENERATED from 59957503.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59957503, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When your opponent activates a Spell/Trap Card, or monster effect, by paying their Life Points: Negate the activation, and if you do, return it to the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Cash Back" });
