// GENERATED from 65046521.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65046521, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 Spellcaster monster with 1500 DEF from your hand or GY in Attack Position or face-down Defense Position, then, if you control monsters with 2 or more different Attributes",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            faceUp: false,
            pos: "defense",
            race: "Spellcaster",
          },
          n: {
            min: 2,
            max: 99,
            minOnly: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Possessed Partnerships" });
