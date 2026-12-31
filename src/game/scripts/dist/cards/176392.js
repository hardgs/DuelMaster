// GENERATED from 176392.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(176392, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a face-up \"Koa'ki Meiru\" monster(s) on the field would be destroyed during the End Phase, you can destroy this card instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When a face-up \"Koa'ki Meiru\" monster(s) on the field is destroyed during the End Phase, you can Special Summon 1 \"Koa'ki Meiru Token\" (Rock-Type/EARTH/Level 4/ATK 1800/DEF 1800).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Koa'ki Meiru",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Koa'ki Meiru Prototype" });
