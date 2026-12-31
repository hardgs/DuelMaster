// GENERATED from 89693655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89693655, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Apply the following effect, 3 times, in sequence.\n● Each player reveals 1 monster from their Deck that does not have ? ATK. Add the monster with the higher ATK to the hand of the player that revealed it, also destroy the monster with the lower ATK and inflict 500 damage to the player that revealed i",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "lock",
        who: "both",
        dur: "end_turn",
      });
    },
  });
}, { name: "Subspace Battle" });
