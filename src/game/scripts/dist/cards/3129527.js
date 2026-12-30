// GENERATED from 3129527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3129527, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can Special Summon 1 \"Swiftwind Panther Warrior\" from your Deck, also for the rest of this turn, you cannot Special Summon from the Extra Deck, except Fusion Monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["swiftwind panther warrior"],
            exclude: "fusion monsters",
            isFusion: true,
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
}, { name: "Sleepy Scapegoats" });
