// GENERATED from 7574904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(7574904, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Your opponent cannot target this card with Trap effects.",
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can banish 1 card from your hand or field",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        n: 1,
        from: "hand",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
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
        who: "both",
        filter: {
          where: "field",
          who: "both",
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
  c.trigger({
    range: ["grave"],
    description: "add it to your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    event: ["destroyed", "battle_destroyed"],
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "me",
        filter: {
          where: "banished",
          who: "me",
          kind: "monster",
          names: ["myutant"],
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
}, { name: "Myutant Arsenal" });
