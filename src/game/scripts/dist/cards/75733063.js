// GENERATED from 75733063.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(75733063, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "\"meklord\" monster on the field, except this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"meklord\" monster on the field, except this card",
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
    description: "This card gains 200 ATK for each \"Meklord\" monster on the field, except this card.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Meklord Army\" monster from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["meklord army"],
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
}, { name: "Meklord Army of Skiel" });
