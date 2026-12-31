// GENERATED from 5285665.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5285665, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy an opponent's monster that battles this card at the end of the Damage Step.",
    operation: async (g) => {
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
    },
  });
}, { name: "Elemental HERO Neo Bubbleman" });
