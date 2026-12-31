// GENERATED from 60883493.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60883493, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Reveal up to 1 each of DARK, EARTH, and FIRE monsters in your hand; apply the following effect(s) in sequence, based on the number revealed.\n● 1+: Inflict 400 damage to your opponent, then you can Special Summon 1 \"Vanquish Soul\" monster from your hand.\n● 2+: Inflict 600 damage to your opponent, als",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["vanquish soul"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            names: ["vanquish soul"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_effect",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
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
