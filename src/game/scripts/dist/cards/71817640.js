// GENERATED from 71817640.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op, kit_target } from '../kit.js';

export default defineCard(71817640, (c) => {
  c.continuous({
    stat: {
      atk: 300,
      def: 300,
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
            names: ["dracoslayer"],
          },
        },
      });
    },
    description: "All \"Dracoslayer\" monsters on the field gain 300 ATK/DEF.",
  });
  c.activate({
    range: ["hand"],
    description: "destroy it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Dragonic Pendulum" });
