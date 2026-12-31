// GENERATED from 65400671.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(65400671, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "link_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Link Summoned: You can Special Summon 1 Tuner from your Extra Deck in Defense Position, with a Level less than or equal to the total original Levels of the monsters used as material.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            kind: "monster",
            isTuner: true,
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
  c.quick({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your opponent's Main or Battle Phase (Quick Effect): You can banish this card you control; Special Summon 3 \"Crystron Tokens\" (Machine/WATER/Level 1/ATK 0/DEF 0), but they cannot be Tributed.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Crystron Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "WATER",
      });
    },
  });
}, { name: "Crystron Halqifibrax Prism" });
