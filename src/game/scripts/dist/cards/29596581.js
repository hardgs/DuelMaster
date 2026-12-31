// GENERATED from 29596581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(29596581, (c) => {
  c.ignition({
    range: ["hand", "grave", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "You can discard this card; add to your hand, 1 of your \"Thunder Dragon\" cards that is banished or in your GY, except \"Thunder Dragonroar\".",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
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
      group: "all",
    },
    description: "If this card is banished, or sent from the field to the GY: You can Special Summon 1 \"Thunder Dragon\" monster from your Deck in Defense Position, but return it to the hand during the End Phase.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["thunder dragon"],
            race: "Dragon",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Thunder Dragonroar" });
