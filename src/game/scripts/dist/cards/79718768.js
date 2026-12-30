// GENERATED from 79718768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79718768, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy this card if your opponent activates a card or effect that targets a card(s) in the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Out of the Blue" });
