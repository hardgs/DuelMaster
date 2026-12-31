// GENERATED from 24673894.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(24673894, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When an opponent's monster declares an attack: Target the attacking monster; negate the attack, and if you do, change it to Defense Position and it cannot change its battle position while it is face-up on the field. Then, your opponent chooses 1 of these effects.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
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
}, { name: "Changing Destiny" });
