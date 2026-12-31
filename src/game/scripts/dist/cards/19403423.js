// GENERATED from 19403423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19403423, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "For the rest of this Duel, apply the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You cannot activate monster effects in the hand.", "Draw 2 cards instead of 1 for your normal draw during your Draw Phase.", "You can conduct 2 Normal Summons/Sets per turn, not just 1. You can banish this "], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          kind: "monster",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Time-Tearing Morganite" });
