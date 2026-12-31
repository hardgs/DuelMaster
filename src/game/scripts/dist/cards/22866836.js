// GENERATED from 22866836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22866836, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate 1 of the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 EARTH Machine Xyz Monster you control in Attack Position and 1 monster ", "Target 1 EARTH Machine Xyz Monster you control in Defense Position and 1 Spell/T"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Spin Turn" });
