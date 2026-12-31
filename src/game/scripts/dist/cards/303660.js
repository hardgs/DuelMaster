// GENERATED from 303660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(303660, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to \"Jinzo\".",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          names: ["jinzo"],
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "While this card is equipped, the equipped monster's effect does not negate the effects of its controller's Trap Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card is removed from the field, destroy the equipped monster. This card's activation and effect cannot be negated.",
    operation: async (g) => {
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
}, { name: "Amplifier" });
