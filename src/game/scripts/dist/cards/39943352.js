// GENERATED from 39943352.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(39943352, (c) => {
  c.ignition({
    range: ["spell"],
    description: "attach this card to it as material.",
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
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "attach",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 material from this card;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSet",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can place this card in your Pendulum Zone.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSet",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Daidaratant the Ooze Giant" });
