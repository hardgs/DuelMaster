// GENERATED from 1340142.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1340142, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, destroy that monster(s), then remove 3 Resonance Counters from your field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Varar, Vaalmonican Concord" });
