// GENERATED from 23693634.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(23693634, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 100 ATK for every Warrior-Type monster in any Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 100,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "Special Summon that target.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["battle_destroyed"],
        reason: "battle",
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
        who: "both",
        filter: {
          where: "grave",
          who: "both",
          kind: "monster",
          race: "Warrior",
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
}, { name: "Colossal Fighter" });
