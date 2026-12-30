// GENERATED from 66431519.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66431519, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your GY (if it was there when the monster was destroyed) or hand (even if not).",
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
}, { name: "Sacred Fire King Garunix" });
