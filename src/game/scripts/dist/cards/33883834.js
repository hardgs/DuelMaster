// GENERATED from 33883834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(33883834, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send this card from your hand to the Graveyard;",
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
          t: "target",
        },
        prop: "indestructible_battle",
        dur: "end_turn",
        both: false,
      });
    },
  });
}, { name: "Shien's Squire" });
