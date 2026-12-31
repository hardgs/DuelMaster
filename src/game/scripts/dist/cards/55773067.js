// GENERATED from 55773067.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55773067, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When your opponent draws for their normal draw in their Draw Phase: Your opponent discards 1 card they just drew.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        who: "opponent",
        n: 1,
      });
    },
  });
}, { name: "Drop Off" });
