// GENERATED from 76504386.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(76504386, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle, except with a \"Number\" monster.",
    props: ["indestructible_battle"],
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can detach 1 material from this card, then target 1 monster you control; the first time it would be destroyed by battle or card effect this turn, it is not destroyed.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When the second attack of each turn is declared: You can make this card gain 2500 ATK, and if you do, it gains this effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When this card destroys a monster by battle and sends it to the GY: You can Spec"], "Choose an effect");
      if ((opt === 1)) {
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
      }
    },
  });
}, { name: "Number 39: Utopia, Emissary of Light" });
