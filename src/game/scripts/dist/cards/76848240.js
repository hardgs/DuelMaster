// GENERATED from 76848240.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76848240, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 card from your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "summon",
        dur: "end_turn",
      });
    },
  });
}, { name: "Non Aggression Area" });
