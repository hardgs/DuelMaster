// GENERATED from 58419204.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58419204, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "gain 400 Life Points for each Dinosaur-Type monster banished to activate this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 400,
        who: "me",
      });
    },
  });
}, { name: "Survival Instinct" });
