// GENERATED from 25727454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(25727454, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send this card from your hand to the GY;",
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
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 300,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Master Craftsman Gamil" });
