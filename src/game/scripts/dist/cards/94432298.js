// GENERATED from 94432298.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(94432298, (c) => {
  c.ignition({
    range: ["monster"],
    description: "send this card to the Graveyard.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "both",
      })) ? kit_check_cond(g, {
        t: "and",
        c: [{
          t: "phase",
          phase: "standby",
          who: "both",
        }, {
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            names: ["infernoid"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }],
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Void Launch" });
