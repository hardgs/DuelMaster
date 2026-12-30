// GENERATED from 17473466.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17473466, (c) => {
  c.ignition({
    range: ["spell"],
    description: "destroy this card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "destroy this card, and if you do, Special Summon 1 \"Nerva the Power Patron of Creation\" from your Extra Deck (this is treated as a Fusion Summon).",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Power Patron\" or \"Artmage\" monster from your Deck or face-up Extra Deck, except \"Nervedo the Shadebeast Power Patron\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            faceUp: true,
            names: ["power patron"],
            exclude: "nervedo the shadebeast power patron",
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
}, { name: "Nervedo the Shadebeast Power Patron" });
