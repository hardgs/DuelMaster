// GENERATED from 79407975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79407975, (c) => {
  c.ignition({
    range: ["banished"],
    description: "You can banish all other DARK monsters from your field and GY; this card gains 500 ATK for each card banished this way.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Rainbow Dark Dragon" });
