// GENERATED from 52240819.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(52240819, (c) => {
  c.trigger({
    range: ["monster"],
    description: "it loses 1000 ATK for each \"Abyss Actor\" monster you currently control, until the end of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["normal_summoned", "special_summoned"],
      }) : $0);
    },
    event: ["normal_summoned", "special_summoned"],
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
        op: "stat",
        sel: {
          t: "target",
        },
        atk: -1000,
        def: 0,
        dur: "end_turn",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "Set that card.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "by")) ? kit_check_cond(g, {
        t: "event",
        event: "battle_destroyed",
      }) : $0);
    },
    event: "battle_destroyed",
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
          names: ["abyss script"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Abyss Actor - Evil Heel" });
