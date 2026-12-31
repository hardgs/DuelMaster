// GENERATED from 59057953.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59057953, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have 2 \"Abyss Actor\" cards in your Pendulum Zones: Add 2 \"Abyss Actor\" Pendulum Monsters with different names from your Deck to your Extra Deck face-up.",
    condition: (g) => {
      return ((g.spellTraps(g.player, (x) => {
        return x.typeIncludes("Pendulum");
      })[0] != null) && (g.spellTraps(g.player, (x) => {
        return x.typeIncludes("Pendulum");
      })[1] != null));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addExtraDeck",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["abyss actor"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Abyss Actors Back Stage" });
