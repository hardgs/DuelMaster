// GENERATED from 18478530.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(18478530, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can Special Summon 1 Level 5 or higher \"Valkyrie\" monster from your hand or Deck.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            names: ["valkyrie"],
            atkMax: 2000,
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "event",
          event: ["destroyed"],
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["valkyrie"],
            levelMin: 5,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Loge's Flame" });
