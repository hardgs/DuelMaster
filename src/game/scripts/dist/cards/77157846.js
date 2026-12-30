// GENERATED from 77157846.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77157846, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can return this card to the hand.",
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
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card.",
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
}, { name: "Shade the Obscure" });
