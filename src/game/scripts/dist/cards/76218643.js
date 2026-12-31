// GENERATED from 76218643.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76218643, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If you control a face-up Tuner monster, this card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "When a face-up Tuner monster(s) you control is removed from the field, gain 800 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 800,
        who: "me",
      });
    },
  });
}, { name: "Black Potan" });
