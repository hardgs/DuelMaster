// GENERATED from 57030525.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57030525, (c) => {
  c.ignition({
    range: ["monster"],
    description: "send this card from the field to the GY, and if you do, Special Summon 1 Level 5 or lower \"Armed Dragon\" monster from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Armed Dragon Thunder LV3" });
