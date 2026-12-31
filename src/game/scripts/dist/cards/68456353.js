// GENERATED from 68456353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68456353, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 3,
    description: "Activate only if you control a face-up \"Naturia\" monster and have at least 1 card in your hand. Negate the activation of an opponent's Spell/Trap Card and destroy it. Then, send 1 card from your hand to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Exterio's Fang" });
