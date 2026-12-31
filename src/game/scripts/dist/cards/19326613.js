// GENERATED from 19326613.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(19326613, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon up to 1 LIGHT \"Fairy Tail\" monster each from your hand, GY, and banishment, with different names, also you cannot Special Summon for the rest of this turn, except Spellcaster monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["fairy tail"],
            race: "Fairy",
            attribute: "LIGHT",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.trigger({
    range: ["banished"],
    speed: 2,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is banished, or sent to the GY except from the field: You can Set this card, but it cannot be activated unless you control a \"Fairy Tail\" monster.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Once Upon a Fairy Tail" });
