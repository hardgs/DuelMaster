// GENERATED from 36730805.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36730805, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control exactly 1 Tuner and no other monsters: Special Summon 1 Level 4 or lower \"Speedroid\" monster from your Deck. Neither player can activate cards or effects when that monster is Special Summoned.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["speedroid"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "lock",
        who: "both",
        dur: "end_turn",
      });
    },
  });
}, { name: "Speedlift" });
