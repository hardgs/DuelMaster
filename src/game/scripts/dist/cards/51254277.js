// GENERATED from 51254277.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51254277, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "At the end of the Battle Phase, if this card attacked: Banish it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Big Jaws" });
