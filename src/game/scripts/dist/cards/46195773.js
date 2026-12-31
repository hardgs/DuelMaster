// GENERATED from 46195773.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(46195773, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "When this card declares an attack on a Level 6 or higher Synchro Monster: Halve the ATK of the attack target until the end of the Damage Step.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        key: "atk",
        factor: 0.5,
        dur: "permanent",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card cannot be targeted by the effects of Level 6 or lower monsters.",
    props: ["cannot_be_targeted"],
  });
}, { name: "Turbo Warrior" });
