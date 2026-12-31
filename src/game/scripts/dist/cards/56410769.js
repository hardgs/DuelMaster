// GENERATED from 56410769.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_pay, kit_target } from '../kit.js';

export default defineCard(56410769, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 material from this card, then target 1 monster on the field; change its battle position.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While all monsters you control are in Attack Position, they gain 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Ripple Bird" });
