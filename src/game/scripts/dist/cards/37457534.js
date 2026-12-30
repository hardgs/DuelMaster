// GENERATED from 37457534.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(37457534, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 600 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 600,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.trigger({
    range: ["spell"],
    description: "Inflict 600 damage to your opponent.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    mandatory: true,
    event: ["destroyed", "battle_destroyed"],
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Ancient Gear Tank" });
