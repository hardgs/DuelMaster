// GENERATED from 4253484.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4253484, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can shuffle it into the Deck;",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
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
            race: "Beast",
            names: ["gladiator beast"],
            exclude: "gladiator beast hoplomus",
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
}, { name: "Gladiator Beast Hoplomus" });
