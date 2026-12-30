// GENERATED from 4820694.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(4820694, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, halve your opponent's LP.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "me",
      }) : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 2,
          max: 2,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["constellar"],
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "halveLp",
        who: "opponent",
      });
    },
  });
}, { name: "Constellar Tempest" });
