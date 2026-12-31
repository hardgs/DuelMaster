// GENERATED from 35911108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(35911108, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All other Cyberse monsters you control gain 300 ATK/DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Cyberse",
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can Tribute 1 Cyberse monster, then target 1 face-up monster your opponent controls; destroy it.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Cyberse",
          kind: "monster",
        },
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
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Launcher Commander" });
