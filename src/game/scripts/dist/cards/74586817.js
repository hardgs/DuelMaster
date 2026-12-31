// GENERATED from 74586817.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(74586817, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Main Phase (Quick Effect): You can banish both this face-up card from the field and 1 random card from your opponent's hand, face-up, until your next Standby Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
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
    description: "during your opponent's Standby Phase: You can target 1 banished card; return it to the GY.",
    condition: (g) => {
      return ((g.phase === "standby") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "both",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card is in your GY: You can target 1 other card in the GY; shuffle both that card and this card from the GY into the Deck.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "both",
        filter: {
          excludeSelf: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "PSY-Framelord Omega" });
