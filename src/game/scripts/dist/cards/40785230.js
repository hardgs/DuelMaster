// GENERATED from 40785230.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40785230, (c) => {
  c.ignition({
    range: ["spell", "field"],
    description: "You can remove 12 counters from this card; Special Summon it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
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
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if your opponent Special Summons a monster(s) from the Extra Deck (except during the Damage Step): You can banish 12 cards from your hand, field, and/or GY, face-down; it becomes the End Phase of this turn.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase: Return this card to the hand, then you can Special Summon 1 of your \"Veda\" monsters that is banished or in your hand, Deck, or GY.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave", "banished", "hand"],
          filter: {
            names: ["veda"],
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
}, { name: "Veda Kalarcanum" });
