// GENERATED from 21900719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21900719, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 1 card from your hand to the Graveyard;",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: -500,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Twin Swords of Flashing Light - Tryce" });
