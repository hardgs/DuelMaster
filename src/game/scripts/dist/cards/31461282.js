// GENERATED from 31461282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31461282, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only control 1 \"Miracle Stone\". All Spellcaster monsters you control gain 500 ATK/DEF for each \"Fortune Fairy\" monster you control with different names.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["miracle stone"],
            race: "Spellcaster",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an attack is declared involving your \"Fortune Fairy\" monster: You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Miracle Stone" });
