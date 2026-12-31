// GENERATED from 33508719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(33508719, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    description: "FLIP: Both players discard as many cards as possible from their hands, then each player draws 5 cards.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        who: "both",
        all: true,
        n: 99,
      });
      await kit_op(g, {
        op: "draw",
        n: 5,
        who: "both",
      });
    },
  });
}, { name: "Morphing Jar" });
