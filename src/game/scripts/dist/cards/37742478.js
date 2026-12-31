// GENERATED from 37742478.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(37742478, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase: You can return this face-up card from the field to the hand.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "damage_step",
    description: "During the Damage Step, when a LIGHT monster you control battles (Quick Effect): You can send this card from your hand to the GY; that monster gains ATK equal to the ATK of the opponent's monster it is battling, until the end of this turn.",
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
        op: "statPer",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        source: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
        },
        key: "atk",
        dur: "end_turn",
      });
    },
  });
}, { name: "Honest" });
