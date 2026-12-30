// GENERATED from 91949988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91949988, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict piercing battle damage.",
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
}, { name: "Gaia Dragon, the Thunder Charger" });
