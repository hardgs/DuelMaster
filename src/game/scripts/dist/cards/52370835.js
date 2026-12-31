// GENERATED from 52370835.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(52370835, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "if you control a face-up \"Heroic\" monster: You can send this card from your hand to the Graveyard; for the rest of this turn, you take no Battle Damage and \"Heroic\" monsters you control cannot be destroyed by battle.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["heroic"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
}, { name: "Heroic Challenger - Swordshield" });
