// GENERATED from 6276588.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6276588, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard, select 1 Level 4 or lower \"Karakuri\" monster in your Graveyard, and Special Summon it in face-up Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Karakuri Ninja mdl 919 \"Kuick\"" });
