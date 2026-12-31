// GENERATED from 46033517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(46033517, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a card or effect during the Battle Phase (Quick Effect): You can pay half your LP; negate that activation, and if you do, halve your opponent's LP.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is destroyed by battle or card effect: You can Special Summon up to 3 of your banished \"Machina\" monsters, whose total Levels equal 12 or less.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "banished",
          filter: {
            names: ["machina"],
            kind: "monster",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Machina Ruinforce" });
