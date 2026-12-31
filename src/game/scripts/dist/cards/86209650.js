// GENERATED from 86209650.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(86209650, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card is destroyed and sent to the Graveyard by battle, both players gain 800 Life Points.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 800,
        who: "me",
      });
    },
  });
}, { name: "Stray Asmodian" });
