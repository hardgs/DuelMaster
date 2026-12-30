// GENERATED from 75917088.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(75917088, (c) => {
  c.trigger({
    range: ["monster"],
    description: "gain 800 Life Points for each monster you control.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "me",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "me",
      }) : $1);
    },
    mandatory: true,
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 800,
        who: "me",
      });
    },
  });
}, { name: "Princess Pikeru" });
