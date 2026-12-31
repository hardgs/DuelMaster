// GENERATED from 67223587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67223587, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only when you Special Summon a \"Gladiator Beast\" monster. Special Summon 1 Level 4 or lower \"Gladiator Beast\" monster from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["gladiator beast"],
            race: "Beast",
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Double Tag Team" });
