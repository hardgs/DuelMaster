// GENERATED from 93085839.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93085839, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand or Graveyard.",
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
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Noble Knight Eachtar" });
