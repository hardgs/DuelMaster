// GENERATED from 15978426.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15978426, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card is Normal or Special Summoned: You can send 1 \"Performapal\" monster from your Deck to the Graveyard, except \"Performapal Secondonkey\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["performapal"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If you have 2 cards in your Pendulum Zones, you can add it to your hand instead.",
    condition: (g) => {
      return ((g.spellTraps(g.player, (x) => {
        return x.typeIncludes("Pendulum");
      })[0] != null) && (g.spellTraps(g.player, (x) => {
        return x.typeIncludes("Pendulum");
      })[1] != null));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Performapal Secondonkey" });
