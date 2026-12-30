// GENERATED from 11501629.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(11501629, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send this card to the Graveyard;",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "both",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "both",
      }) : $0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Kickfire" });
