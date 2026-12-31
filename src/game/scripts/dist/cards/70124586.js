// GENERATED from 70124586.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(70124586, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "If this card is Summoned: Return all Set Spell and Trap Cards on the field to the hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can banish this card from your Graveyard, then target 1 Set Spell/Trap Card your opponent controls; that Set card cannot be activated until the end of your opponent's next turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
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
        where: "spelltrap",
        who: "opponent",
        filter: {
          kind: "spelltrap",
          faceUp: false,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Holding Legs" });
