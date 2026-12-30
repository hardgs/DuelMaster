// GENERATED from 33872334.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33872334, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 300 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 300,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can add this card to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Phoenix Gearblade" });
