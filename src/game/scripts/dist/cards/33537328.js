// GENERATED from 33537328.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33537328, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If there is no face-up Field Spell Card on the field, destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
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
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card for attacks.",
    props: ["cannot_be_targeted"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card can attack your opponent directly.",
    props: ["direct_attack"],
  });
}, { name: "Earthbound Immortal Cusillu" });
