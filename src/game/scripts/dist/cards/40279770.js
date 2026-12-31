// GENERATED from 40279770.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40279770, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only when you take damage from a card effect. Special Summon 1 Level 4 or lower \"Blackwing\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["blackwing"],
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
}, { name: "Black Feather Beacon" });
