// GENERATED from 89493368.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89493368, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict 800 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "you can negate the attack of 1 monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Summon Reactor SK" });
