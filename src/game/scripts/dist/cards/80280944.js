// GENERATED from 80280944.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80280944, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, and if you do, this card gains 200 ATK for each of your banished Dinosaur monsters.",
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
}, { name: "Giant Rex" });
