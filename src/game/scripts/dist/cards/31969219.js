// GENERATED from 31969219.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31969219, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Banish it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Banish it, also all cards with that name from your opponent's field and GY (face-down).",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: true,
      });
    },
  });
}, { name: "Baneshade" });
