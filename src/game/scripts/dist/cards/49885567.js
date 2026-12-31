// GENERATED from 49885567.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49885567, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can banish 1 \"Ritual Beast\" card from your Deck, face-up.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["ritual beast"],
            race: "Beast",
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Spiritual Beast Cannahawk" });
