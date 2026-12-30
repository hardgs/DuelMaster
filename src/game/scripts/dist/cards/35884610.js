// GENERATED from 35884610.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35884610, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 1000 ATK and DEF, also if it battles an opponent's monster, any battle damage it inflicts to your opponent is doubled.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can return this card to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "U.A. Powered Jersey" });
