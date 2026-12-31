// GENERATED from 94515289.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(94515289, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card is destroyed by battle and sent to the Graveyard, while you control no monsters, you can discard 1 card to Special Summon this card from the Graveyard in face-up Defense Position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          faceUp: true,
        },
      });
    },
  });
}, { name: "Frozen Fitzgerald" });
