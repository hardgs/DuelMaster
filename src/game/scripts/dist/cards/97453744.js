// GENERATED from 97453744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(97453744, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay LP so that you only have 500 left; at the start of the Battle Phase this turn, double the ATK of 1 monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        key: "atk",
        factor: 2,
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When an attack is declared involving your opponent's monster: You can detach 1 material from this card, then target 1 face-up monster your opponent controls; this card gains ATK equal to that monster's ATK until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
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
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Heroic Champion - Claivesolish" });
