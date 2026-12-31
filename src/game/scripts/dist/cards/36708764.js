// GENERATED from 36708764.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36708764, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When an opponent's monster declares an attack: Roll a six-sided die and apply the result.\n1: Halve your LP.\n2: Make that attack a direct attack.\n3: Choose 1 monster you control, change the attack target to it, and perform damage calculation.\n4: Choose 1 other monster your opponent controls, change t",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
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
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Roulette Spider" });
