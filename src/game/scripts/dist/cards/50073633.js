// GENERATED from 50073633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(50073633, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Normal or Special Summoned: You can reveal your entire hand, and if you revealed a card that mentions \"Light and Darkness Ritual\", you can draw 3 cards, then discard 2 cards, also for the rest of this turn, you can only Special Summon once from the Extra Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 2,
        filter: [],
      });
    },
  });
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Tribute this card; Special Summon 1 Ritual Monster that mentions \"Light and Darkness Ritual\" from your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tributeSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["light and darkness ritual"],
            kind: "monster",
            isRitual: true,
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
}, { name: "Celtic Mystic" });
