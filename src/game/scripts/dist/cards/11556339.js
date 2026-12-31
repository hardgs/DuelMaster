// GENERATED from 11556339.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11556339, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If you control a \"Ritual Beast\" monster: Destroy monsters on the field up to the number of \"Ritual Beast\" monsters you currently control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["ritual beast"],
            race: "Beast",
            kind: "monster",
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Ritual Beast Steeds" });
