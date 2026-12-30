// GENERATED from 30643162.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30643162, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict piercing battle damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "piercing",
        dur: "permanent",
      });
    },
  });
}, { name: "Strike Slash" });
