// GENERATED from 78610936.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(78610936, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, return it to the Extra Deck, then, if there is a Monster Card in the Graveyard among those detached Xyz Materials, Special Summon as many of those monsters as possible from the Graveyard to your opponent's side of the field in face-up Defense Position.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          faceUp: true,
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Xyz Encore" });
