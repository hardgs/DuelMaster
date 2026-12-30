// GENERATED from 29223325.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(29223325, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy that target, and if you do, Set 1 \"Artifact\" monster directly from your Deck to your Spell & Trap Zone as a Spell Card.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "both",
        filter: {
          where: "spelltrap",
          who: "both",
          kind: "spelltrap",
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
}, { name: "Artifact Ignition" });
