// GENERATED from 51735257.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(51735257, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "cannot_attack",
        dur: "permanent",
      });
    },
  });
}, { name: "Number 50: Blackship of Corn" });
