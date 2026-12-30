// GENERATED from 60883493.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60883493, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 400 damage to your opponent",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
    },
  });
  c.activate({
    description: "you can Special Summon 1 \"Vanquish Soul\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["vanquish soul"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Inflict 600 damage to your opponent, also this turn, \"Vanquish Soul\" monsters you control cannot be destroyed by card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Inflict 800 damage to your opponent",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
  c.activate({
    description: "you can destroy all monsters on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Vanquish Soul Snow Devil" });
