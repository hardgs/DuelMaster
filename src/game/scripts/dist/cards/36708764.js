// GENERATED from 36708764.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36708764, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Halve your LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "halveLp",
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Negate the attack",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Destroy that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Roulette Spider" });
