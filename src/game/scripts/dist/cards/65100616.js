// GENERATED from 65100616.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65100616, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card (from your hand) to your zone a Link Monster points to.",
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
}, { name: "Link Infra-Flier" });
