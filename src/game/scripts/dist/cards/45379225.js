// GENERATED from 45379225.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45379225, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can remove from play 1 Psychic-Type monster from your Graveyard to gain 1200 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1200,
        who: "me",
      });
    },
  });
}, { name: "Psychic Lifetrancer" });
