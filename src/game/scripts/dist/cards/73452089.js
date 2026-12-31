// GENERATED from 73452089.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(73452089, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props: ["piercing"],
  });
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "When a card or effect is activated that targets a card on the field (Quick Effect): You can discard 1 card; negate the activation, and if you do, destroy it.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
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
}, { name: "Dark Cavalry" });
