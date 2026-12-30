// GENERATED from 59785059.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(59785059, (c) => {
  c.ignition({
    range: ["hand"],
    description: "destroy them, and if you do, Special Summon this card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "hand",
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 3,
          max: 3,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "any",
          names: ["igknight"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "return it to the hand",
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
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["igknight"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Igknight Champion" });
