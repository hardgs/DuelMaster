// GENERATED from 93724592.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93724592, (c) => {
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
  c.ignition({
    range: ["monster"],
    description: "When this card is flipped face-up, select 1 face-up monster on the field, and send it to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Karakuri Ninja mdl 339 \"Sazank\"" });
