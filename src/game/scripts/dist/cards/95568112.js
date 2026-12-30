// GENERATED from 95568112.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95568112, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can place this card in your Pendulum Zone.",
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSet",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Rain Bozu" });
