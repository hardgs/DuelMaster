// GENERATED from 87639778.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87639778, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can add 1 \"Harpie's Feather Duster\" from your Deck or GY to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["harpie's feather duster"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Harpie's Feather Storm" });
