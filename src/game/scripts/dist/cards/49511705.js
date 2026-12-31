// GENERATED from 49511705.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49511705, (c) => {
  c.quick({
    range: ["set"],
    speed: 3,
    description: "Once per turn, if an activated card effect tosses coins, immediately after it resolves, apply the following effect(s), depending on the number of heads.\n● 1+: Inflict 500 damage to your opponent.\n● 2+: Destroy 1 card your opponent controls.\n● 3+: Look at your opponent's hand and discard 1 card from ",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "banish",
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
}, { name: "Proton Blast" });
