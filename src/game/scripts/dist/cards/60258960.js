// GENERATED from 60258960.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60258960, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Remove 3 Spell Counters from this card to destroy all monsters on the field except this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "remove",
        kind: "Spell",
        n: 3,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Legendary Flame Lord" });
