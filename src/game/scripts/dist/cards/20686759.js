// GENERATED from 20686759.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(20686759, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a \"Morphtronic\" monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          names: ["morphtronic"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Morphtronic Rusty Engine" });
