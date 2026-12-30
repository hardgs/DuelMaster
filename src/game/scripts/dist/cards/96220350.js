// GENERATED from 96220350.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(96220350, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Level 5 Warrior monster from your Deck to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Warrior",
            level: 5,
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "card discarded",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "card discarded",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "this card gains 200 ATK for each card discarded.",
  });
}, { name: "Idaten the Conqueror Star" });
