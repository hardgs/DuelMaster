// GENERATED from 53670497.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(53670497, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your opponent's turn: You can send 1 \"Hieratic\" monster from your Deck to your Graveyard.",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your turn: You can target 1 of your banished \"Hieratic\" monsters; return that target to the Graveyard.",
    condition: (g) => {
      return g.isMyTurn;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "me",
        filter: {
          names: ["hieratic"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When this face-up card on the field is sent to the Graveyard: Target 1 \"Hieratic\" monster in your Graveyard; Special Summon that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["hieratic"],
          kind: "monster",
        },
      });
    },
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
}, { name: "Hieratic Seal From the Ashes" });
