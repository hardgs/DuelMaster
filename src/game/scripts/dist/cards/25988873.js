// GENERATED from 25988873.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25988873, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 Winged Beast-Type \"Dragunity\" monster from your hand, then equip it with this card.",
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
            race: "Beast",
            names: ["dragunity"],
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
}, { name: "Dragunity Partisan" });
