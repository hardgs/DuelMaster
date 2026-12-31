// GENERATED from 42709949.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42709949, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "The equipped monster gains 900 ATK for each card in either Graveyard that has the same name it does.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 900,
        dur: "end_turn",
      });
    },
  });
}, { name: "Phalanx Pike" });
