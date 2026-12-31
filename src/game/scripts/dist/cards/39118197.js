// GENERATED from 39118197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39118197, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If another \"Karakuri\" monster on the field is destroyed, this card gains 400 ATK.",
    stat: {
      atk: 400,
    },
  });
}, { name: "Karakuri Bushi mdl 6318 \"Muzanichiha\"" });
