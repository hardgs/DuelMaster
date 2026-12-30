// GENERATED from 50071178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(50071178, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "selfLocation",
          where: "hand",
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
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can destroy that monster.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "monster",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "King of Yamimado" });
