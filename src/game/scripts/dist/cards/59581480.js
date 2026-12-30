// GENERATED from 59581480.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59581480, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card (from your hand) to your center Main Monster Zone.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
}, { name: "Elfnote Tinia" });
