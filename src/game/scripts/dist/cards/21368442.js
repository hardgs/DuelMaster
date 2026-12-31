// GENERATED from 21368442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(21368442, (c) => {
  c.ignition({
    range: ["banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Each of your opponent's monsters in the same column as one of your \"S-Force\" monsters is banished when it leaves the field.",
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Normal or Special Summoned: You can add 1 \"S-Force\" card from your Deck to your hand, except \"S-Force Gravitino\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["s-force"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "S-Force Gravitino" });
