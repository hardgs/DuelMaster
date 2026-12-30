// GENERATED from 78579058.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78579058, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 monster that mentions \"Atlantis, City of the Sea Dragon\" from your Deck.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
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
            names: ["atlantis, city of the sea dragon"],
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
}, { name: "Levia-Dragoon - Daedalus" });
