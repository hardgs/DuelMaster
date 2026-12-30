// GENERATED from 77336644.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77336644, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Red Dragon Archfiend\" from your Graveyard.",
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
            race: "Dragon",
            names: ["red dragon archfiend"],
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
}, { name: "Red Dragon Archfiend/Assault Mode" });
