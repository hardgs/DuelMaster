// GENERATED from 72321198.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(72321198, (c) => {
  c.quick({
    range: ["hand"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a card or effect is activated (Quick Effect): You can reveal this card in your hand; Special Summon 1 \"Arcana Force\" monster from your hand in Defense Position.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    cost: (g) => {
      g.reveal([g.card]);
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
            names: ["arcana force"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Summoned: Toss a coin.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Heads: Destroy 1 monster you control, and if you do, take damage equal to its or", "Tails: Destroy 1 monster your opponent controls, and if you do, inflict damage t"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "damagePer",
          who: "opponent",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          stat: "atk",
          mult: 1,
        });
      }
    },
  });
}, { name: "Arcana Force XII - The Hangman" });
