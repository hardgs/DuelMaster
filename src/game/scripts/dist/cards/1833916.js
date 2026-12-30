// GENERATED from 1833916.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1833916, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, change this card to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card in Attack Position.",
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
}, { name: "Heroic Challenger - Thousand Blades" });
