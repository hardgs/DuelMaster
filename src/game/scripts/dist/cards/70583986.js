// GENERATED from 70583986.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70583986, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can return any number of face-up cards you control to the owner's hand. For each card returned to the owner's hand by this effect, this card gains 500 ATK until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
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
}, { name: "Dewloren, Tiger King of the Ice Barrier" });
