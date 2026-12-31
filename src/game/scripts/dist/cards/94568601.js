// GENERATED from 94568601.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94568601, (c) => {
  c.continuous({
    range: ["monster"],
    description: "During your Battle Phase, if your opponent controls a monster after this card's first attack, this card can make a second attack.",
    props: ["attack_twice"],
  });
  c.ignition({
    range: ["monster"],
    description: "Negate any Trap effects that target this card on the field, and if you do, destroy that Trap.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Tyrant Dragon" });
