// GENERATED from 47556396.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47556396, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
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
}, { name: "Subterror Behemoth Speleogeist" });
