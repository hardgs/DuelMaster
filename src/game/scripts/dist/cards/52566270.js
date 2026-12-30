// GENERATED from 52566270.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52566270, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Magnet Warrior\" or \"Magna Warrior\" monster from your GY with a different name than the cards you control.",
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
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["magnet warrior"],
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
}, { name: "Epsilon The Magnet Warrior" });
