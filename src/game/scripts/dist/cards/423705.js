// GENERATED from 423705.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(423705, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If either player equips an Equip Card(s) to this card: Destroy that Equip Card(s).",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Gearfried the Iron Knight" });
