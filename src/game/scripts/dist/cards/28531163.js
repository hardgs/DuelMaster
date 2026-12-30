// GENERATED from 28531163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28531163, (c) => {
  c.ignition({
    range: ["monster"],
    description: "It loses 500 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: -500,
        def: 0,
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Its ATK becomes 0.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 0,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Its effects are negated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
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
}, { name: "Apocavities" });
