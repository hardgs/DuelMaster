// GENERATED from 27657173.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27657173, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand, then increase its Level by 1.",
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
}, { name: "Red-Eyes Black Meteor Dragon" });
