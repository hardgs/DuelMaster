// GENERATED from 79418153.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79418153, (c) => {
  c.ignition({
    range: ["monster"],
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
}, { name: "Lancer Archfiend" });
