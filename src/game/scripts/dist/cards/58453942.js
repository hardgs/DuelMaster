// GENERATED from 58453942.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58453942, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can pay 800 Life Points and select 1 other face-up Psychic-Type monster you control. That monster can attack twice during each Battle Phase. This card cannot attack the turn you activate this effect.",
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
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Psychic Snail" });
