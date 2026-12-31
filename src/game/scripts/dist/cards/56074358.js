// GENERATED from 56074358.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(56074358, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a monster's battle position is changed, place 1 Morph Counter on this card. All \"Morphtronic\" monsters gain 300 ATK for each Morph Counter on this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Morph",
        n: 1,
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
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["morphtronic"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 300,
        dur: "end_turn",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    description: "When this card is destroyed and sent from the field to the Graveyard, you can Special Summon 1 \"Morphtronic\" monster from your Graveyard.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["morphtronic"],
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
}, { name: "Morphtronic Map" });
