// GENERATED from 54569495.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54569495, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand, and if you do, the damage you take from that battle is halved.",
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
}, { name: "Marincess Crown Tail" });
