// GENERATED from 47082621.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(47082621, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned: You can target cards in your opponent's field and/or GY, up to the number of your banished monsters with 2500 ATK or DEF; return them to the hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "opponent",
        filter: {
          kind: "monster",
          atk: 2500,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Monsters your opponent controls lose 2500 ATK during the Battle Phase only.",
    stat: {
      atk: -2500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Regenesis Overlord" });
