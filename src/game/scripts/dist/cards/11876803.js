// GENERATED from 11876803.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11876803, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand, then if you activated this effect during the turn your opponent activated a card or effect",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Lunalight\" monster from your face-up Extra Deck or GY, except a Level 5 monster, but it cannot activate its effects.",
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
            names: ["lunalight"],
            exclude: "a level 5 monster",
            level: 5,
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
}, { name: "Lunalight Scarlet Tiger" });
