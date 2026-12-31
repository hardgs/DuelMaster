// GENERATED from 41562624.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(41562624, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "normal_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is Normal Summoned, you can: Special Summon 1 \"Shiranui Spectralsword\" monster from your hand or Deck, also you cannot Special Summon monsters for the rest of this turn, except Zombie monsters.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["shiranui spectralsword"],
            kind: "monster",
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
  c.trigger({
    range: ["banished"],
    speed: 1,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is banished: You can draw 1 card, then discard 1 card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Shiranui Squire" });
