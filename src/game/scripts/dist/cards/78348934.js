// GENERATED from 78348934.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(78348934, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "banish them, and if you do, 1 \"Buster Blader\" monster or 1 \"Destruction Sword\" monster you control gains 500 ATK and DEF for each of those banished monsters, until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 3,
        },
        where: "grave",
        who: "opponent",
        filter: {
          where: "grave",
          who: "opponent",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "add this card to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Karma of the Destruction Swordsman" });
