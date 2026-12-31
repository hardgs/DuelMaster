// GENERATED from 15180041.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15180041, (c) => {
  c.continuous({
    range: ["monster"],
    description: "during the Standby Phase: This card gains 500 ATK.",
    stat: {
      atk: 500,
    },
  });
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a Spell Card is activated (Quick Effect): You can negate the activation.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle, or if this card in its owner's control is destroyed by an opponent's card effect: You can Special Summon 1 \"Silent Swordsman\" monster from your hand or Deck, except \"Silent Swordsman\", ignoring its Summoning conditions.",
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
            names: ["silent swordsman"],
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
}, { name: "Silent Swordsman" });
