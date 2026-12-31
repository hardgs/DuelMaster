// GENERATED from 80555116.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80555116, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "When your opponent Normal Summons a monster, this card gains 300 ATK until the End Phase.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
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
        atk: 300,
        dur: "end_turn",
      });
    },
  });
}, { name: "Naturia Guardian" });
