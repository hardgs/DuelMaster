// GENERATED from 50357013.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50357013, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send monster(s) from your hand and/or face-up field to the GY whose total Levels equal 10; draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Tokusano Shinkyojin" });
