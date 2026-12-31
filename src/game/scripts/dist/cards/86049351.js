// GENERATED from 86049351.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86049351, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When an attack is declared involving a \"Battlin' Boxer\" monster you control and an opponent's monster: Negate the attack, and if you do, send that monster you control to the Graveyard, then 1 \"Battlin' Boxer\" monster you control (in Attack Position, if you declared the attack) gains ATK equal to the",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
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
}, { name: "Last Counter" });
