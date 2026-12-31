// GENERATED from 61159609.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61159609, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "The first time each \"Magistus\" monster equipped with an Equip Card would be destroyed by battle each turn, it is not destroyed. You can only use 1 of the following effects of \"Trismagistus\" per turn, and only once that turn.\n● During your Main Phase: You can Special Summon 1 Level 4 Spellcaster mons",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            race: "Spellcaster",
            kind: "monster",
            level: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["magistus"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Trismagistus" });
