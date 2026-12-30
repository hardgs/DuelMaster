// GENERATED from 85182315.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(85182315, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Obelisk the Tormentor\" from your hand or GY, and if you do, it is unaffected by your opponent's card effects this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["obelisk the tormentor"],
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
  c.activate({
    range: ["hand"],
    description: "You can banish this card from your GY;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "grave",
          filter: {
            where: "grave",
            who: "opponent",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "The Breaking Ruin God" });
