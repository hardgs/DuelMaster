// GENERATED from 18158393.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(18158393, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation, then if you have \"Visas Starfrost\", or a monster with 1500 ATK/2100 DEF, on your field or in your GY",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.activate({
    description: "You can banish this card from your GY",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 3,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["mannadium"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Mannadium Reframing" });
