// GENERATED from 15495787.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15495787, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, and if you do, it cannot be destroyed by battle or card effects this turn.",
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
}, { name: "Superheavy Samurai Prepped Defense" });
