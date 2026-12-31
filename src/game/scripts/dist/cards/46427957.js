// GENERATED from 46427957.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46427957, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this attacking card destroys an opponent's monster by battle: You can activate this effect; this card can make a second attack in a row.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
}, { name: "Ruin, Queen of Oblivion" });
