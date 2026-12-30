// GENERATED from 51447164.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51447164, (c) => {
  c.quick({
    range: ["monster"],
    description: "You can send 1 card from your hand to the Graveyard;",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.quick({
    range: ["monster"],
    description: "Special Summon this card.",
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
}, { name: "T.G. Blade Blaster" });
