// GENERATED from 45869829.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(45869829, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 Quick-Play Spell in your GY, except \"Quick Booster\"; shuffle that target into the Deck.",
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
          names: ["quick booster"],
          kind: "spell",
          isQuickPlay: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If this card you control is destroyed by your opponent's card and sent to your GY: You can add 1 Quick-Play Spell from your Deck to your hand, except \"Quick Booster\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "spell",
            isQuickPlay: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Quick Booster" });
