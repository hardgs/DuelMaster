// GENERATED from 79757784.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(79757784, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned while you control a \"Melodious\" monster: You can add 1 \"Polymerization\" from your Deck or Graveyard to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["polymerization"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is sent to the Graveyard as a Fusion Material for a Fusion Summon: You can target 1 \"Melodious\" monster you control; it loses 500 ATK, and if it does, inflict 500 damage to your opponent.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["melodious"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -500,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Tamtam the Melodious Diva" });
