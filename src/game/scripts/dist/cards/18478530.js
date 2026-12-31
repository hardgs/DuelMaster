// GENERATED from 18478530.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18478530, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If this card in your possession is destroyed by an opponent's card effect: You can Special Summon 1 Level 5 or higher \"Valkyrie\" monster from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["valkyrie"],
            kind: "monster",
            levelMin: 5,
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
}, { name: "Loge's Flame" });
