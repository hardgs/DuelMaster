// GENERATED from 45898858.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45898858, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Tribute 2 \"Hydrogeddon\" and 1 \"Oxygeddon\"; Special Summon 1 \"Water Dragon\" from your hand, Deck, or GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["water dragon"],
            race: "Dragon",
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
}, { name: "Bonding - H2O" });
