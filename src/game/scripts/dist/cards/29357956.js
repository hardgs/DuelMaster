// GENERATED from 29357956.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(29357956, (c) => {
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "your opponent cannot activate cards or effects until the end of the Damage Step.",
  });
  c.trigger({
    range: ["monster"],
    description: "Special Summon 2 \"Gladiator Beast\" monsters from your Deck.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "me",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "me",
      }) : $1);
    },
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["gladiator beast"],
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Gladiator Beast Nerokius" });
