// GENERATED from 75162696.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op, kit_target } from '../kit.js';

export default defineCard(75162696, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon that target to your side of the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "opponent",
        filter: {
          where: "grave",
          who: "opponent",
          kind: "monster",
          race: "Dragon",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    props: ["cannot_be_attack_target"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            faceUp: true,
            race: "Fairy",
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up Fairy-Type monsters for attacks, except this one.",
  });
}, { name: "Victoria" });
