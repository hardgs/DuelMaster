// GENERATED from 70456282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70456282, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by Tributing 1 \"Blackwing\" monster.",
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
}, { name: "Assault Blackwing - Kunai the Drizzle" });
