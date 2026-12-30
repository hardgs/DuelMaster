// GENERATED from 41488249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41488249, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "you take no battle damage from battles involving your declared Normal Monsters or your \"Primite\" monsters (for the rest of this turn), then if you control no monsters",
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
  c.activate({
    description: "you can Special Summon 1 declared Normal Monster from your Deck or GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            isNormal: true,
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
}, { name: "Primite Howl" });
