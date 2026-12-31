// GENERATED from 53199020.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53199020, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this card in face-up Attack Position by Tributing 1 \"Fabled\" monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["fabled"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Fabled Dianaira" });
