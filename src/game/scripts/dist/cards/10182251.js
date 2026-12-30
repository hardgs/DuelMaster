// GENERATED from 10182251.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(10182251, (c) => {
  c.ignition({
    range: ["hand"],
    description: "This card gains 200 ATK, also its control cannot switch.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "hand",
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["lyrilusc"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 200,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Lyrilusc - Beryl Canary" });
