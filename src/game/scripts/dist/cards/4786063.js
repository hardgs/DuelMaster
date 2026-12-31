// GENERATED from 4786063.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(4786063, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 \"Superheavy Samurai\" monster you control; equip this monster from your hand or your side of the field to that target.",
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
          names: ["superheavy samurai"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "You can discard this card, then target 1 Defense Position \"Superheavy Samurai\" monster you control; until the end of this turn, it loses 800 DEF, but cannot be destroyed by battle or by card effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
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
          names: ["superheavy samurai"],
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
        dur: "end_turn",
        def: -800,
      });
    },
  });
}, { name: "Superheavy Samurai Soulfire Suit" });
