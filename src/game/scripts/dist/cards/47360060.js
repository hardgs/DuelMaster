// GENERATED from 47360060.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(47360060, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell Card, Trap Card, or monster effect is activated: Tribute 1 \"Hieratic\" monster; negate the activation, and if you do, destroy it.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["hieratic"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Hieratic Seal of Reflection" });
