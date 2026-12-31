// GENERATED from 30353551.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30353551, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the End Phase of each turn, select a number of Level 2 or lower Normal Monsters from your Deck equal to the number of your Level 2 or lower Normal Monsters destroyed as a result of battle during that turn, and Special Summon them to your side of the field. The Deck is then shuffled.",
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
}, { name: "Human-Wave Tactics" });
