// GENERATED from 90386276.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(90386276, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "discard 1 card, and if you do, Special Summon that monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["diabell"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
  c.activate({
    description: "Special Summon it.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "me",
        filter: {
          where: "spelltrap",
          who: "me",
          kind: "spelltrap",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Sinful Spoils Sanctification" });
