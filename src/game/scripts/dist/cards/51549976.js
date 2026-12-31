// GENERATED from 51549976.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(51549976, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 5 face-up \"Inzektor\" cards you control to the Graveyard; destroy all cards your opponent controls, also, during the Battle Phase of this turn, your opponent cannot activate monster effects that activate in the hand or Graveyard.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 5,
        filter: {
          names: ["inzektor"],
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "monster",
        dur: "end_turn",
      });
    },
  });
}, { name: "Final Inzektion" });
