// GENERATED from 32965616.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32965616, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish 3 monsters from your GY;",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "event",
        },
        approx: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Elemental Grace Doriado" });
