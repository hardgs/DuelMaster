// GENERATED from 13582837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13582837, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, while you have no cards in your hand, you can draw 1 card and reveal it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "For a Monster Card drawn with this effect, inflict damage to your opponent equal to the Level of that monster x 200.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "level",
        mult: 200,
      });
    },
  });
}, { name: "Infernity Randomizer" });
