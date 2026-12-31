// GENERATED from 19827717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19827717, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 Monster Card from your hand to the Graveyard. Return 1 of your monsters destroyed and sent to your Graveyard as a result of battle during this turn to your hand at the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          kind: "monster",
        },
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Return of the Doomed" });
