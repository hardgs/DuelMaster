// GENERATED from 8794055.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(8794055, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add 1 \"Ghoti\" monster from your Deck to your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "banished",
          who: "both",
          kind: "monster",
          race: "Fish",
          isSynchro: true,
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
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
            names: ["ghoti"],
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
  c.trigger({
    range: ["spell"],
    description: "banish it",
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
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          race: "Fish",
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
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "The Most Distant, Deepest Depths" });
