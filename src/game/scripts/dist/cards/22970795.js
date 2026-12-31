// GENERATED from 22970795.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(22970795, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "If you have \"Skull Servant\" or \"King of the Skull Servants\" in your GY: You can send this card from your hand or field to the GY; send cards from the top of your Deck to the GY, up to the number of \"Skull Servant\" and \"King of the Skull Servants\" in your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can banish this card from your GY, then target 1 \"Skull Servant\" or \"King of the Skull Servants\" in your GY; Special Summon it.",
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
        where: "grave",
        who: "me",
        filter: {
          names: ["skull servant", "king of the skull servants"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Wightlord" });
