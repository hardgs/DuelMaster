// GENERATED from 47149093.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47149093, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "You can only control 1 \"Crystal Brilliance\". Each \"Crystal Beast\" monster you control gains ATK equal to its original DEF. If a \"Crystal Beast\" card(s) is placed in your Spell & Trap Zone, even during the Damage Step: You can send this face-up card to the GY; Special Summon 1 \"Crystal Beast\" monster",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["crystal beast"],
            race: "Beast",
            kind: "monster",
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
}, { name: "Crystal Brilliance" });
