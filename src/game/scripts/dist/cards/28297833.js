// GENERATED from 28297833.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(28297833, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "If this card is Normal Summoned: Shuffle all banished cards into the Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "banished",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each card shuffled into the Main Deck by this effect.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "deck",
          filter: [],
        }, g)));
      },
    },
  });
  c.trigger({
    range: ["banished"],
    speed: 1,
    event: "banished",
    mandatory: true,
    description: "If this card is banished: Each player banishes 5 cards from the top of their Deck (or their entire Deck, if less than 5).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Necroface" });
