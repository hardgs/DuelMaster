// GENERATED from 26435595.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26435595, (c) => {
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
}, { name: "Patissciel Couverture" });
