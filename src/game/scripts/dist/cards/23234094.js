// GENERATED from 23234094.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(23234094, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned by the effect of an \"Evoltile\" monster: You can Special Summon 1 Level 6 or lower FIRE Dinosaur-Type monster from your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            race: "Dinosaur",
            attribute: "FIRE",
            kind: "monster",
            levelMax: 6,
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
}, { name: "Evolsaur Elias" });
