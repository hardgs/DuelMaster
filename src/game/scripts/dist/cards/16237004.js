// GENERATED from 16237004.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(16237004, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Xyz Summoned, or if a Trap you own is banished: You can target 1 of your banished Traps; attach it to this card.",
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
        where: "banished",
        who: "me",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can detach any number of materials from this card, then target 1 DARK monster in your GY or banishment with a Level equal to the number detached; Special Summon it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "me",
        filter: {
          attribute: "DARK",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Shamanite Shamanknight" });
