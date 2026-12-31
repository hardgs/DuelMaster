// GENERATED from 24550676.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24550676, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
    props: ["cannot_be_targeted"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card can make a second attack during each Battle Phase.",
    props: ["attack_twice"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "at the end of the Damage Step, if this card attacked a monster: You can destroy all Special Summoned monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Lunalight Leo Dancer" });
