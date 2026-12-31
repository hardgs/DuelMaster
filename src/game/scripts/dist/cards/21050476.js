// GENERATED from 21050476.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(21050476, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "You can reveal this card in your hand; return 1 \"Argostars\" Continuous Trap you control to the hand, and if you do, Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: "spelltrap",
          filter: {
            names: ["argostars"],
            kind: "trap",
            isContinuous: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["hand", "grave"],
    description: "You can banish this card you control; Set 1 Continuous Trap from your hand.",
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
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            kind: "trap",
            isContinuous: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Argostars - Fierce Parthe" });
