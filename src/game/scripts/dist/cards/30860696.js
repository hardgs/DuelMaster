// GENERATED from 30860696.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30860696, (c) => {
  c.continuous({
    range: ["monster"],
    description: "During your Battle Phase, this card cannot be destroyed by battle and you take no battle damage from attacks involving this card.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "If this card attacks a monster, after damage calculation: That attack target loses 500 ATK until the end of this turn.",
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
        atk: -500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Rocket Warrior" });
