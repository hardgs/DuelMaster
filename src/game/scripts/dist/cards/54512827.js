// GENERATED from 54512827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54512827, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can change this card to face-down Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "facedown",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can negate the attack, and if you do, Special Summon this card from your hand in face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Ghostrick Lantern" });
