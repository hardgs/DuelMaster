// GENERATED from 84013237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(84013237, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    description: "When a monster declares an attack: You can detach 1 material from this card; negate the attack.",
    condition: (g) => {
      return (g.attack != null);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card is targeted for an attack, while it has no material: Destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Number 39: Utopia" });
