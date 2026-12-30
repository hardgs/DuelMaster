// GENERATED from 87294988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(87294988, (c) => {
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
            race: "Plant",
            exclude: "this one",
          },
        },
      });
    },
    description: "Your opponent cannot target face-up Plant monsters for attacks, except this one.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Plant monster from your Deck, except \"Chirubimé, Princess of Autumn Leaves\".",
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
            race: "Plant",
            names: ["chirubimé, princess of autumn leaves"],
            exclude: "chirubimé, princess of autumn leaves",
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
}, { name: "Chirubimé, Princess of Autumn Leaves" });
