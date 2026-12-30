// GENERATED from 36586443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36586443, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Gain 1000 Life Points for each face-up \"Elemental HERO\" monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Elemental Recharge" });
