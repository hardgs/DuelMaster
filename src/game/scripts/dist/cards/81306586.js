// GENERATED from 81306586.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(81306586, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All face-up WATER monsters you control gain 200 ATK.",
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        attribute: "WATER",
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card is flipped face-up: Target 1 card your opponent controls; return that target to the hand.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: [],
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
}, { name: "Nightmare Penguin" });
