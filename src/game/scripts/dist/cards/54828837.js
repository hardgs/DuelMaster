// GENERATED from 54828837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54828837, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "To Special Summon \"Hamon, Lord of Striking Thunder\" using its own procedure, you can also use face-down Spells you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["hamon, lord of striking thunder"],
            race: "Thunder",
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
}, { name: "Cerulean Skyfire" });
