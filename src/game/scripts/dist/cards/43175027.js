// GENERATED from 43175027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43175027, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the attack, and if you do, Special Summon 1 Level 4 or lower WATER monster from your hand, except \"Glacial Beast Blizzard Wolf\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card in Attack Position, but banish it when it leaves the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Glacial Beast Blizzard Wolf" });
