// GENERATED from 22174866.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(22174866, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While your LP is higher than your opponent's, face-up monsters your opponent controls lose 500 ATK and DEF.",
    stat: {
      atk: -500,
      def: -500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
        faceUp: true,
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
    description: "if you gain LP: Target 1 Spell/Trap Card your opponent controls; return it to the hand.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "opponent",
        filter: {
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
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
}, { name: "Aromage Cananga" });
