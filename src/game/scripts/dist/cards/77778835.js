// GENERATED from 77778835.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(77778835, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon as many copies of \"Harpie Lady\" as possible from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["harpie lady"],
          },
          n: {
            min: 1,
            max: 99,
          },
        },
        pos: "attack",
      });
    },
  });
  c.trigger({
    range: ["spell"],
    description: "destroy those monsters.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["left_field"],
      }) : $0);
    },
    mandatory: true,
    event: "left_field",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Hysteric Party" });
