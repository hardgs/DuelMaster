// GENERATED from 7443908.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7443908, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 LIGHT Warrior monster from your hand.",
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
            race: "Warrior",
            attribute: "LIGHT",
            level: 5,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Hayate the Earth Star" });
