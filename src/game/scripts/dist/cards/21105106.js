// GENERATED from 21105106.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(21105106, (c) => {
  c.ignition({
    range: ["hand"],
    description: "During either player's Main Phase 1: You can discard this card and 1 \"Nekroz\" Spell Card; your opponent cannot Special Summon monsters from the Extra Deck during this phase.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "summon",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "ritual_summoned",
    description: "When this card is Ritual Summoned: You can banish all other cards on the field and in the Graveyards.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Nekroz of Sophia" });
