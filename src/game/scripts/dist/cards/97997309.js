// GENERATED from 97997309.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97997309, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Change 1 monster on the field to face-down Defense Position or face-up Attack Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            faceUp: false,
            pos: "defense",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "facedown",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Banish 1 card your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Spellbook of Fate" });
