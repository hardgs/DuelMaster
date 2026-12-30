// GENERATED from 19326613.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19326613, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon up to 1 LIGHT \"Fairy Tail\" monster each from your hand, GY, and banishment, with different names, also you cannot Special Summon for the rest of this turn, except Spellcaster monsters.",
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
            race: "Spellcaster",
            attribute: "LIGHT",
            names: ["fairy tail"],
            exclude: "spellcaster monsters",
          },
          n: {
            min: 0,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Once Upon a Fairy Tail" });
