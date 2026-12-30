// GENERATED from 93023479.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(93023479, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Add 1 \"Gravekeeper's\" monster with 1500 or less DEF from your Deck to your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "equipped")) ? kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      }) : $0);
    },
    mandatory: true,
    event: "sent_to_grave",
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
            names: ["gravekeeper's"],
            exclude: "deck",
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
}, { name: "Gravekeeper's Recruiter" });
