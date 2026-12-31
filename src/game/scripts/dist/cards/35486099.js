// GENERATED from 35486099.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(35486099, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target up to 2 \"Crystal Beast\" monsters in your Graveyard; place those targets face-up in your Spell & Trap Card Zone as Continuous Spell Cards.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 2,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["crystal beast"],
          race: "Beast",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Crystal Blessing" });
