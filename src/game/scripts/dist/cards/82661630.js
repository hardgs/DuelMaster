// GENERATED from 82661630.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(82661630, (c) => {
  c.continuous({
    stat: {
      atk: 300,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "any",
            names: ["ryu-ge"],
          },
        },
      });
    },
    description: "\"Ryu-Ge\" monsters you control gain 300 ATK.",
  });
  c.activate({
    range: ["hand"],
    description: "negate the activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Ryu-Ge Realm - Dino Domains" });
