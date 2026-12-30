// GENERATED from 18621798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(18621798, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the activation",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "Special Summon it, but it has its effects negated, also it is destroyed during the End Phase.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          race: "Beast",
          attribute: "FIRE",
          names: ["fire king avatar arvata"],
          exclude: "fire king avatar arvata",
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
}, { name: "Fire King Avatar Arvata" });
