// GENERATED from 74218258.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74218258, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can only control 1 \"The Weather Rainbowed Canvas\". \"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n● If your opponent controls a monster (Quick Effect): You can banish this card; Special Summon 1 \"The Weather\" monster with",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["the weather"],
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
}, { name: "The Weather Rainbowed Canvas" });
