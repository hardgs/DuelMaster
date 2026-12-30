// GENERATED from 70101178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(70101178, (c) => {
  c.ignition({
    range: ["hand"],
    description: "you can Special Summon this card (from your hand).",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
          n: {
            min: 2,
            max: 99,
            minOnly: true,
          },
        }, {
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
            names: ["eagle shark"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Panther Shark" });
