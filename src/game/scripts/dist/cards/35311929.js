// GENERATED from 35311929.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35311929, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card, then, if you control another Plant monster",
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
}, { name: "Fengli the Soldrapom" });
