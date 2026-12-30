// GENERATED from 32559361.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32559361, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 300 damage to your opponent for each Xyz Material attached to this card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "inflict 800 damage to your opponent for each.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Number C9: Chaos Dyson Sphere" });
