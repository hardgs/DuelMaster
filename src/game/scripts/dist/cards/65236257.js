// GENERATED from 65236257.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65236257, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Destroy Spell/Trap Cards on the field equal to the number of other \"tellarknight\" cards you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["tellarknight"],
            kind: "spelltrap",
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Tellarknight Genesis" });
