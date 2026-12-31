// GENERATED from 90743290.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90743290, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Each time a \"Spellbook\" Spell Card is activated, increase this card's Level by 2 and ATK by 300.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 2,
        dur: "end_turn",
      });
    },
  });
}, { name: "Hermit of Prophecy" });
