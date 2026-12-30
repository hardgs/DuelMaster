// GENERATED from 80651316.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(80651316, (c) => {
  c.trigger({
    range: ["monster"],
    description: "It gains 200 ATK.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    mandatory: true,
    event: "special_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 200,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Evoltile\" monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["evoltile"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Evolsaur Cerato" });
